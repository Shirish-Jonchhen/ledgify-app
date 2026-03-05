import '../entities/bank_entity.dart';

abstract class BankRepository {
  Future<List<BankEntity>> getAllBanks();

  Future<void> addBank(BankEntity bank);

  Future<void> updateBank(BankEntity bank);

  Future<void> deleteBank(String id);
}
