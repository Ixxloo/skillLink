import 'package:flutter/material.dart';
import 'package:flutterproject/models/skills.dart';
import 'package:flutterproject/models/tasks.dart';
import 'package:flutterproject/store/app_store.dart';
import 'package:flutterproject/theme/app_colors.dart';
class ExploreScreen extends StatefulWidget {
  final AppStore store;
  final VoidCallback onChanged;

  const ExploreScreen({
    super.key,
    required this.store,
    required this.onChanged,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController(
      text: widget.store.searchQuery,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 24),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            'Explore',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 6),

          Text(
            'Discover tasks and talented people',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,

      style: const TextStyle(
        color: AppColors.text,
      ),

      decoration: InputDecoration(
        hintText: 'Search tasks or skills...',

        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.primary,
        ),

        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
          icon: const Icon(
            Icons.clear,
            color: AppColors.primary,
          ),
          onPressed: () {
            _searchController.clear();
            widget.store.setSearchQuery('');
            widget.onChanged();
          },
        )
            : null,

        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.primary,
          ),
        ),
      ),

      onChanged: (value) {
        widget.store.setSearchQuery(value);
        widget.onChanged();
      },
    );
  }
  Widget _buildSwitch(bool isSkills) {
    return Container(
      padding: const EdgeInsets.all(4),

      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        children: [
          Expanded(
            child: _buildSwitchButton(
              'Skills',
              Icons.workspace_premium_outlined,
              isSkills,
              ExploreType.skills,
            ),
          ),

          Expanded(
            child: _buildSwitchButton(
              'Tasks',
              Icons.assignment_outlined,
              !isSkills,
              ExploreType.tasks,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildSwitchButton(
      String title,
      IconData icon,
      bool selected,
      ExploreType type,
      ) {
    return GestureDetector(
      onTap: () {
        widget.store.setExploreType(type);
        widget.onChanged();
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
        ),

        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary
              : Colors.transparent,

          borderRadius: BorderRadius.circular(12),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(
              icon,
              size: 20,
              color: selected
                  ? Colors.white
                  : AppColors.text,
            ),

            const SizedBox(width: 8),

            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: selected
                    ? Colors.white
                    : AppColors.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildCategories(List<String> categories) {
    return SizedBox(
      height: 48,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,

        itemBuilder: (context, index) {
          final category = categories[index];

          final isSelected =
              widget.store.selectedCategory.toLowerCase() ==
                  category.toLowerCase();

          return Padding(
            padding: const EdgeInsets.only(right: 8),

            child: FilterChip(
              label: Text(category),

              selected: isSelected,

              backgroundColor: Colors.white,
              selectedColor: AppColors.primary,

              showCheckmark: false,

              labelStyle: TextStyle(
                color: isSelected
                    ? Colors.white
                    : AppColors.text,
              ),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              side: BorderSide.none,

              onSelected: (value) {
                widget.store.setSelectedCategory(
                  value ? category : 'All',
                );

                widget.onChanged();
              },
            ),
          );
        },
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final isSkills =
        widget.store.exploreType == ExploreType.skills;

    final List<SkillModel> skillsList =
        widget.store.filteredSkills;

    final List<TaskModel> tasksList =
        widget.store.filteredTasks;

    final categories = widget.store.categories;

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            Container(
              color: AppColors.text,
              child: _buildHeader(),
            ),

            Expanded(
              child: Container(
                color: AppColors.text,

                child: Container(
                  padding: const EdgeInsets.all(16),

                  decoration: const BoxDecoration(
                    color: AppColors.background,

                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [
                      _buildSearchField(),

                      const SizedBox(height: 16),

                      _buildSwitch(isSkills),

                      const SizedBox(height: 12),

                      _buildCategories(categories),

                      const SizedBox(height: 16),

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            isSkills
                                ? 'Available Skills'
                                : 'Available Tasks',

                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.text,
                            ),
                          ),

                          Text(
                            '${isSkills ? skillsList.length : tasksList.length} results',

                            style: const TextStyle(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Expanded(
                        child: isSkills
                            ? ListView.builder(
                          itemCount: skillsList.length,

                          itemBuilder: (context, index) {
                            final skill =
                            skillsList[index];

                            return Card(
                              color: Colors.white,

                              child: ListTile(
                                leading: const Icon(
                                  Icons.workspace_premium,
                                  color: AppColors.primary,
                                ),

                                title: Text(skill.title),

                                subtitle: Text(
                                  '${skill.category}\n'
                                      '${skill.description}',
                                ),
                              ),
                            );
                          },
                        )
                            : ListView.builder(
                          itemCount: tasksList.length,

                          itemBuilder: (context, index) {
                            final task =
                            tasksList[index];

                            return Card(
                              color: Colors.white,

                              child: ListTile(
                                leading: const Icon(
                                  Icons.assignment,
                                  color: AppColors.primary,
                                ),

                                title: Text(task.title),

                                subtitle: Text(
                                  '${task.category}\n'
                                      '${task.description}',
                                ),

                                trailing: Text(
                                  '\$${task.budget}',
                                  style: const TextStyle(
                                    color: AppColors.text,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}