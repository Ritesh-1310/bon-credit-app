import '../domain/credit_card.dart';

abstract class CardRepository {
  Future<List<CreditCard>> fetchCards();
}

class MockCardRepository implements CardRepository {
  const MockCardRepository();

  @override
  Future<List<CreditCard>> fetchCards() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      CreditCard(
        id: 'cc_1',
        name: 'HDFC Regalia Gold',
        bank: 'HDFC Bank',
        apr: 18.49,
        network: 'Visa Signature',
        annualFee: '₹2,500 (1st yr waived on ₹3L spend)',
        benefits: [
          'Complimentary airport lounge access (12/yr)',
          '5X Reward Points on travel & dining',
          'Free insurance cover up to ₹1 Cr',
        ],
        cardNumber: '4111 1111 1111 1234',
        expiry: '12/28',
        holder: 'Abhinav Jain',
      ),
      CreditCard(
        id: 'cc_2',
        name: 'SBI Elite',
        bank: 'State Bank of India',
        apr: 15.99,
        network: 'Mastercard World',
        annualFee: '₹4,999',
        benefits: [
          'Complimentary Club Vistara & Trident Privilege membership',
          '6 International & 8 Domestic lounge visits',
          '10,000 bonus reward points every year',
        ],
        cardNumber: '5500 0000 0000 5678',
        expiry: '05/27',
        holder: 'Ritesh Ranjan',
      ),
      CreditCard(
        id: 'cc_3',
        name: 'Axis Ace Credit Card',
        bank: 'Axis Bank',
        apr: 21.0,
        network: 'Visa Platinum',
        annualFee: '₹499 (waived on ₹10,000 monthly spend)',
        benefits: [
          '5% cashback on bill payments via Google Pay',
          '4% cashback on Swiggy, Zomato, Ola',
          '1.5% unlimited cashback on all other spends',
        ],
        cardNumber: '6521 0000 0000 9876',
        expiry: '09/26',
        holder: 'Shivani Kumari',
      ),
      CreditCard(
        id: 'cc_4',
        name: 'ICICI Amazon Pay',
        bank: 'ICICI Bank',
        apr: 20.5,
        network: 'Visa',
        annualFee: '₹0 (Lifetime free)',
        benefits: [
          '5% cashback for Prime members on Amazon',
          '3% for non-Prime Amazon users',
          '2% on partner merchants & 1% elsewhere',
        ],
        cardNumber: '4532 0000 0000 4567',
        expiry: '03/29',
        holder: 'Ravikant Tiwari',
      ),
      CreditCard(
        id: 'cc_5',
        name: 'Kotak Royale Signature',
        bank: 'Kotak Mahindra Bank',
        apr: 19.5,
        network: 'Visa Signature',
        annualFee: '₹999',
        benefits: [
          '4x reward points on dining & international spends',
          'Fuel surcharge waiver across all petrol pumps',
          'Complimentary railway lounge access',
        ],
        cardNumber: '6011 0000 0000 7890',
        expiry: '11/27',
        holder: 'Rishabh Shukla',
      ),
    ];
  }
}
