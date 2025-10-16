import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';

class UserListWidget extends StatelessWidget {
  final Stream<List<UserModel>> stream;

  const UserListWidget({super.key, required this.stream});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<UserModel>>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return ListView.builder(
            scrollDirection: Axis.vertical,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: snapshot.data!.length,
            itemBuilder: (c, index) {
              return GestureDetector(
                child: Container(
                  padding: const EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: tPrimaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10.0),
                    border: const Border(
                        bottom: BorderSide(),
                        top: BorderSide(),
                        left: BorderSide(),
                        right: BorderSide()),
                  ),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: tPrimaryColor,
                      ),
                      child: const Icon(LineAwesomeIcons.user,
                          color: tSecondaryColor),
                    ),
                    title: Text(
                      snapshot.data![index].privateData.fullName,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(snapshot.data![index].privateData.phoneNo),
                        Text(
                          snapshot.data![index].privateData.email,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        } else if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
