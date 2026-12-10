enum UserTypeModel {
  customer,
  nurseryProvider
}

extension UserTypeLabel on UserTypeModel{
  String get label{
    switch (this){
      case UserTypeModel.customer:
        return 'Customer';
      case UserTypeModel.nurseryProvider:
        return 'Nursery Provider';
    }
  }
}