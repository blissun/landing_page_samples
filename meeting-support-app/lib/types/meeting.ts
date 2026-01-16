export interface Agenda {
  id: string;
  title: string;
  description?: string;
  duration: number; // minutes
  isCompleted: boolean;
}

export interface Resource {
  id: string;
  title: string;
  url: string;
}

export interface ParkingLot {
  id: string;
  content: string;
  createdBy: string;
  createdAt: Date;
}

export interface HandRaise {
  id: string;
  userId: string;
  userName: string;
  timestamp: Date;
}

export interface Meeting {
  id: string;
  title: string;
  description?: string;
  startTime?: Date;
  agendas: Agenda[];
  resources: Resource[];
  parkingLot: ParkingLot[];
  handRaises: HandRaise[];
  createdAt: Date;
  updatedAt: Date;
}
