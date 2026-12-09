export class Note {
  id: number;
  title: string;
  body: string;

  constructor(id: number, title: string, body: string) {
    this.id = id;
    this.title = title;
    this.body = body;
  }
}

export const SAMPLE_NOTES: Note[] = [
  new Note(1, 'Replace docking station', 'USB-C dock drops the monitor after sleep.'),
  new Note(2, 'Install DevEco Studio', 'Version 6.1.1 on the new laptops.'),
  new Note(3, 'Grant VPN access', 'Needed for the release build server.'),
  new Note(4, 'Order second monitor', 'For the release desk.'),
  new Note(5, 'Rotate Wi-Fi password', 'Guest network, every quarter.')
];
