
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:taskit/src/ui/landing_page/landing_page_screen.dart';
import 'package:taskit/src/utils/recase.dart';

class CreateOrganizationScreen extends StatefulWidget {
  const CreateOrganizationScreen({super.key});

  @override
  State<CreateOrganizationScreen> createState() =>
      _CreateOrganizationScreenState();
}

class _CreateOrganizationScreenState extends State<CreateOrganizationScreen> {
  TextEditingController orgNameController = TextEditingController();

  bool addMemberMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: addMemberMode
            ? CloseButton()
            : TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Back'),
              ),
        title: addMemberMode ? Text('Invite Team Members') : null,
        actions: [],
      ),
      body: addMemberMode
          ? _InviteMembersScreen(name: orgNameController.text)
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Gap(16),
                ListenableBuilder(
                  listenable: orgNameController,
                  builder: (context, child) {
                    if (orgNameController.text.isEmpty) {
                      return child!;
                    }

                    return CircleAvatar(
                      radius: 32,
                      child: Text(
                        orgNameController.text.characters
                            .take(2)
                            .toString()
                            .toUpperCase(),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    radius: 32,
                    child: Icon(LucideIcons.packagePlus),
                  ),
                ),
                Gap(16),
                Text(
                  'Name of your Organization?',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Gap(16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextFormField(
                    controller: orgNameController,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      hintText: 'Enter name',
                    ),
                  ),
                ),
                Gap(24),
                FractionallySizedBox(
                  widthFactor: 0.9,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                        minimumSize: Size.fromHeight(48)),
                    onPressed: () {
                      setState(() {
                        addMemberMode = true;
                      });
                    },
                    child: Text('Create'),
                  ),
                ),
              ],
            ),
    );
  }
}

class _InviteMembersScreen extends StatelessWidget {
  const _InviteMembersScreen({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 24,
                child: Text(name.characters.take(2).toString().titleCase),
              ),
              Gap(6),
              Text(
                name,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
          Gap(16),
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 8,
              ),
              hintText: 'Enter Email',

            ),
          ),
          Gap(32),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: Size.fromHeight(48)),
            onPressed: () {},
            child: Text('Send Invites'),
          ),
          Gap(16),
          TextButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) {
                  return const LandingPageScreen();
                }));
              },
              child: Text('Skip')),
        ],
      ),
    );
  }
}
