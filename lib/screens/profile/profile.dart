import 'package:bloc_learn/model/profile/profile.dart';
import 'package:bloc_learn/repository/profile_repo.dart';
import 'package:bloc_learn/utils/app_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api_services/profile_service.dart';
import '../../bloc/profile/profile_bloc.dart';
import '../../bloc/profile/profile_event.dart';
import '../../bloc/profile/profile_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Text(
          'Profile',
          style: TextStyle(
            fontFamily: 'Urbanist',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: BlocProvider(
        create: (context) =>
            AuthBloc(ProfileRepo(ProfileApiService()))
              ..add(FetchUserProfileEvent(AppStorage.getUserId()!)),
        child: BlocBuilder<AuthBloc, ProfileState>(
          builder: (context, state) {
            if (state is AuthLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is AuthLoaded) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      _buildHeader(state.user),
                      const SizedBox(height: 16),
                      _buildSection("Personal Info", [
                        infoRow("Age", '${state.user.age}'),
                        infoRow("Gender", '${state.user.gender}'),
                        infoRow("Blood Group", '${state.user.bloodGroup}'),
                        infoRow("Eye Color", '${state.user.eyeColor}'),
                        infoRow("Birth Date", '${state.user.birthDate}'),
                      ]),
                      _buildSection("Contact Info", [
                        infoRow("Email", '${state.user.email}'),
                        infoRow("Phone", '${state.user.phone}'),
                        infoRow("Username", '${state.user.username}'),
                      ]),
                      _buildSection("Address", [
                        infoRow("Street", '${state.user.address.address}'),
                        infoRow("City", '${state.user.address.city}'),
                        infoRow("State", '${state.user.address.state}'),
                        infoRow("Country", '${state.user.address.country}'),
                        infoRow(
                          "Postal Code",
                          '${state.user.address.postalCode}',
                        ),
                      ]),
                      _buildSection("Company", [
                        infoRow("Name", state.user.company.name),
                        infoRow("Department", state.user.company.department),
                        infoRow("Title", state.user.company.title),
                        infoRow("City", state.user.company.address.city),
                      ]),
                      _buildSection("Bank", [
                        infoRow("Card Type", state.user.bank.cardType),
                        infoRow(
                          "Card Number",
                          "**** **** **** ${state.user.bank.cardNumber.substring(12)}",
                        ),
                        infoRow("Currency", state.user.bank.currency),
                        infoRow("IBAN", state.user.bank.iban),
                      ]),
                      _buildSection("Crypto", [
                        infoRow("Coin", state.user.crypto.coin),
                        infoRow("Wallet", state.user.crypto.wallet),
                        infoRow("Network", state.user.crypto.network),
                      ]),
                    ],
                  ),
                ),
              );
            } else if (state is AuthError) {
              return Text(state.message);
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _buildHeader(ProfileData user) {
    return Column(
      children: [
        CircleAvatar(radius: 50, backgroundImage: NetworkImage(user.image)),
        const SizedBox(height: 12),
        Text(
          "${user.firstName} ${user.lastName}",
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontFamily: 'Urbanist',
          ),
        ),
        Text(
          user.role.toUpperCase(),
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontFamily: 'Urbanist',
          ),
        ),
        const SizedBox(height: 6),
        Text(
          user.email,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontFamily: 'Urbanist',
          ),
        ),
      ],
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.red,
                fontWeight: FontWeight.bold,
                fontFamily: 'Urbanist',
              ),
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            flex: 3,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.blueAccent,
                fontFamily: 'Urbanist',
              ),
            ),
          ),
          Flexible(
            flex: 7,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(fontFamily: 'Urbanist',fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
