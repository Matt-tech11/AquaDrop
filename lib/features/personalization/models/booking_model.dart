import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class BookingModel {
  final String? id;
  final String houseId;
  final String clientId;
  final String agentId;
  final String houseTitle;
  final String clientName;
  final String agentName;
  final DateTime? viewingDateTime;
  final String bookingStatus;
  final String confirmationStatus;
  final String additionalNotes;
  final String sentTo;

  BookingModel({
    this.id,
    required this.clientId,
    required this.agentId,
    required this.houseId,
    required this.clientName,
    required this.agentName,
    required this.houseTitle,
    this.viewingDateTime,
    required this.bookingStatus,
    required this.confirmationStatus,
    this.additionalNotes = "",
    required this.sentTo,
  });

  BookingModel empty() => BookingModel(
    clientId: "",
    agentId: "",
    houseId: "",
    houseTitle: "",
    clientName: "",
    agentName: "",
    sentTo: "",
    bookingStatus: BookingStatus.processing.name,
    confirmationStatus: ConfirmationStatus.awaitingResponse.name,
  );

  String get formattedViewingDate =>
      HelperFunctions.getFormattedDate(viewingDateTime!);

  // Convert BookingModel to JSON (for Firestore)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientId': clientId,
      'agentId': agentId,
      'houseId': houseId,
      "houseTitle": houseTitle,
      "clientName": clientName,
      "agentName": agentName,
      'viewingDateTime': viewingDateTime,
      'status': bookingStatus,
      'confirmationStatus': confirmationStatus,

      'additionalNotes': additionalNotes,
      "sentTo": sentTo,
    };
  }

  // Create BookingModel from Firestore snapshot
  factory BookingModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return BookingModel(
      id: snapshot.id,
      clientId: data['clientId'],
      agentId: data['agentId'],
      houseId: data['houseId'],
      houseTitle: data["houseTitle"] ?? "",
      clientName: data["clientName"] ?? "",
      agentName: data["agentName"] ?? "",
      viewingDateTime: (data['viewingDateTime'] as Timestamp).toDate(),
      bookingStatus: data['status'],
      confirmationStatus: data['confirmationStatus'],
      additionalNotes: data['additionalNotes'] ?? "",
      sentTo: data["sentTo"] ?? "",
    );
  }
}

// Define Booking Statuses
enum BookingStatus { processing, confirmed, canceled }

// Define Confirmation Status
enum ConfirmationStatus { awaitingResponse, confirmed, rejected }
