enum Donation {
  requested,
  accepted,
  pickupInitiated,
  pickupCompleted,
  donated,
  nan,
}

String enumToString(Donation enumValue) {
  switch (enumValue) {
    case Donation.requested:
      return "Requested";
    case Donation.accepted:
      return "Accepted";
    case Donation.pickupInitiated:
      return "Pickup Initiated";
    case Donation.pickupCompleted:
      return "Pickup Completed";
    case Donation.donated:
      return "Donated";
    case Donation.nan:
      return "NAN";
  }
}

Donation stringToEnum(String value) {
  switch (value) {
    case "Requested":
      return Donation.requested;
    case "Accepted":
      return Donation.accepted;
    case "Pickup Initiated":
      return Donation.pickupInitiated;
    case "Pickup Completed":
      return Donation.pickupCompleted;
    case "Donated":
      return Donation.donated;
    default:
      return Donation.nan;
  }
}
