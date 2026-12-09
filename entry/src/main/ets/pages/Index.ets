import { ColorMetrics, LengthMetrics } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';
import { KeyCode } from '@kit.InputKit';
import { Logger } from '../common/Logger';
import { Note, SAMPLE_NOTES } from '../model/Note';

const SEARCH_ID: string = 'search';
const TITLE_ID: string = 'title';
const LIST_GROUP: string = 'notesGroup';

@Entry
@Component
struct Index {
  @State notes: Note[] = SAMPLE_NOTES.slice();
  @State selectedId: number = 1;
  @State query: string = '';
  @State title: string = SAMPLE_NOTES[0].title;
  @State body: string = SAMPLE_NOTES[0].body;
  @State lastAction: string = 'Tab moves between panes, arrows move inside the list';
  private nextId: number = 100;
  private pendingFocus: string = '';

  visibleNotes(): Note[] {
    const query: string = this.query.trim().toLowerCase();
    return query.length === 0 ? this.notes :
      this.notes.filter((note: Note) => note.title.toLowerCase().includes(query));
  }

  focus(id: string): void {
    try {
      this.getUIContext().getFocusController().requestFocus(id);
    } catch (error) {
      const err: BusinessError = error as BusinessError;
      Logger.warn('Index', `requestFocus ${id} failed: ${err.code}`);
    }
  }

  report(action: string): void {
    this.lastAction = action;
    Logger.info('Index', action);
  }

  select(note: Note): void {
    this.selectedId = note.id;
    this.title = note.title;
    this.body = note.body;
  }

  onNoteFocus(note: Note): void {
    const id: string = `note-${note.id}`;
    if (this.pendingFocus.length > 0 && this.pendingFocus !== id) {
      this.focus(this.pendingFocus);
      return;
    }
    this.pendingFocus = '';
    this.select(note);
  }

  onNoteAppear(note: Note): void {
    if (this.pendingFocus === `note-${note.id}`) {
      this.pendingFocus = '';
      this.focus(`note-${note.id}`);
    }
  }

  onNoteKey(event: KeyEvent): boolean {
    if (event.keyCode !== KeyCode.KEYCODE_FORWARD_DEL) {
      return false;
    }
    if (event.type === KeyType.Down) {
      this.deleteSelected();
    }
    return true;
  }

  newNote(): void {
    const note: Note = new Note(this.nextId++, 'Untitled note', '');
    this.notes.unshift(note);
    this.query = '';
    this.select(note);
    this.focus(TITLE_ID);
    this.report('Ctrl+N: new note, focus moved to the title');
  }

  save(): void {
    const index: number = this.notes.findIndex((note: Note) => note.id === this.selectedId);
    if (index < 0) {
      return;
    }
    this.notes[index] = new Note(this.selectedId, this.title, this.body);
    this.report(`Ctrl+S: saved “${this.title}”`);
  }

  deleteSelected(): void {
    const index: number = this.notes.findIndex((note: Note) => note.id === this.selectedId);
    if (index < 0) {
      return;
    }
    const removed: Note = this.notes[index];
    this.notes.splice(index, 1);
    if (this.notes.length > 0) {
      const next: Note = this.notes[Math.min(index, this.notes.length - 1)];
      this.pendingFocus = `note-${next.id}`;
      this.select(next);
    }
    this.report(`Delete: removed “${removed.title}”`);
  }

  escape(): void {
    const target: string = `note-${this.selectedId}`;
    if (this.query.length > 0) {
      this.pendingFocus = target;
      this.query = '';
    } else {
      this.focus(target);
    }
    this.report('Esc: search cleared, focus back on the list');
  }

  @Builder
  searchRow() {
    Row({ space: 12 }) {
      TextInput({ text: this.query, placeholder: 'Search notes (Ctrl+F)' })
        .id(SEARCH_ID)
        .layoutWeight(1)
        .height(40)
        .accessibilityText('Search notes')
        .onChange((value: string) => {
          this.query = value;
        })
      Button('New (Ctrl+N)', { type: ButtonType.Normal })
        .borderRadius(8)
        .backgroundColor($r('app.color.accent'))
        .keyboardShortcut('n', [ModifierKey.CTRL])
        .onClick(() => this.newNote())
      Button('Find (Ctrl+F)', { type: ButtonType.Normal })
        .borderRadius(8)
        .fontColor($r('app.color.text_primary'))
        .backgroundColor($r('app.color.status_background'))
        .keyboardShortcut('f', [ModifierKey.CTRL])
        .onClick(() => {
          this.focus(SEARCH_ID);
          this.report('Ctrl+F: focus moved to search');
        })
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 16, bottom: 12 })
  }

  @Builder
  noteList() {
    List({ space: 4 }) {
      ForEach(this.visibleNotes(), (note: Note) => {
        ListItem() {
          Text(note.title)
            .id(`note-${note.id}`)
            .width('100%')
            .padding(12)
            .fontSize(15)
            .fontColor($r('app.color.text_primary'))
            .borderRadius(8)
            .backgroundColor(note.id === this.selectedId ? $r('app.color.row_selected') :
              $r('app.color.card_background'))
            .focusable(true)
            .defaultFocus(note.id === 1)
            .focusBox({
              margin: LengthMetrics.vp(2),
              strokeColor: ColorMetrics.numeric(0xFF0A59F7),
              strokeWidth: LengthMetrics.vp(2)
            })
            .accessibilityText(`Note ${note.title}`)
            .onAppear(() => this.onNoteAppear(note))
            .onFocus(() => this.onNoteFocus(note))
            .onClick(() => this.select(note))
            .onKeyEvent((event: KeyEvent): boolean => this.onNoteKey(event))
        }
      }, (note: Note) => `${note.id}_${note.title}`)
    }
    .width(320)
    .height('100%')
    .focusScopeId(LIST_GROUP, true)
  }

  @Builder
  noteEditor() {
    Column({ space: 12 }) {
      TextInput({ text: this.title, placeholder: 'Title' })
        .id(TITLE_ID)
        .height(40)
        .accessibilityText('Note title')
        .onChange((value: string) => {
          this.title = value;
        })
      TextArea({ text: this.body, placeholder: 'Body' })
        .layoutWeight(1)
        .accessibilityText('Note body')
        .onChange((value: string) => {
          this.body = value;
        })
      Row({ space: 12 }) {
        Button('Save (Ctrl+S)', { type: ButtonType.Normal })
          .borderRadius(8)
          .backgroundColor($r('app.color.accent'))
          .keyboardShortcut('s', [ModifierKey.CTRL])
          .onClick(() => this.save())
        Button('Back to list (Esc)', { type: ButtonType.Normal })
          .borderRadius(8)
          .fontColor($r('app.color.text_primary'))
          .backgroundColor($r('app.color.status_background'))
          .keyboardShortcut(FunctionKey.ESC, [])
          .onClick(() => this.escape())
      }
    }
    .layoutWeight(1)
    .height('100%')
    .alignItems(HorizontalAlign.Start)
  }

  build() {
    Column() {
      this.searchRow()
      Row({ space: 16 }) {
        this.noteList()
        this.noteEditor()
      }
      .layoutWeight(1)
      .width('100%')
      .padding({ left: 20, right: 20, bottom: 12 })

      Text(this.lastAction)
        .width('100%')
        .height(36)
        .padding({ left: 20, right: 20 })
        .fontSize(13)
        .fontColor($r('app.color.text_secondary'))
        .backgroundColor($r('app.color.status_background'))
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.page_background'))
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
