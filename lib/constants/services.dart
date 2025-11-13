import '../models/service.dart';

class ServiceConstants {
  static final List<Service> services = [
    Service(
      id: '1',
      code: 'S-01',
      name: 'Tambal Ban Dalam',
      description: 'Reparasi lubang ban dalam',
      basePrice: 15000.0,
    ),
    Service(
      id: '2',
      code: 'S-02',
      name: 'Tambal Ban Tubeless',
      description:
          'Reparasi kebocoran ban tubeless dengan metode string atau jamur',
      basePrice: 20000.0,
    ),
    Service(
      id: '3',
      code: 'S-03',
      name: 'Ganti Ban Baru',
      description:
          'Jasa pemasangan ban baru (vendor menyediakan/pengguna beli sendiri)',
      basePrice: 10000.0,
    ),
  ];

  static Service getServiceById(String id) {
    return services.firstWhere((service) => service.id == id);
  }

  static Service getServiceByCode(String code) {
    return services.firstWhere((service) => service.code == code);
  }
}
