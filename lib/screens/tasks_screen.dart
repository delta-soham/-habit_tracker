import 'package:flutter/material.dart';
import '../theme/pixel_theme.dart';
import 'lib/widgets/fixed_quest_card.dart';
import 'lib/widgets/task_tile.dart';

class TasksScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PixelTask',
              style: PixelTheme.darkTheme.textTheme.headlineLarge,
            ),
            Text(
              'LEVEL 12 • HERO',
              style: TextStyle(
                color: PixelTheme.primaryNeon,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hydration Status',
              style: PixelTheme.darkTheme.textTheme.titleMedium,
            ),
            SizedBox(height: 12),
            _buildHydrationMainCard(),
            SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: FixedQuestCard(
                    title: 'Sleep',
                    detail: '8hr streak',
                    icon: Icons.nightlight_round,
                    color: PixelTheme.secondaryNeon,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: FixedQuestCard(
                    title: 'Workout',
                    detail: 'Pending',
                    icon: Icons.fitness_center,
                    color: PixelTheme.accentNeon,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Today's Quests",
                  style: PixelTheme.darkTheme.textTheme.titleMedium,
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.add,
                    size: 16,
                    color: PixelTheme.primaryNeon,
                  ),
                  label: Text(
                    'NEW TASK',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  style: TextButton.styleFrom(
                    backgroundColor: PixelTheme.cardBackground,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            TaskTile(
              title: 'Complete project report',
              xp: '+50 XP',
              isDone: true,
            ),
            TaskTile(title: 'Read 10 pages', xp: '+20 XP', isDone: false),
            TaskTile(title: 'Grocery shopping', xp: '+30 XP', isDone: false),
          ],
        ),
      ),
    );
  }

  Widget _buildHydrationMainCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: PixelTheme.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.water_drop, color: Colors.blue, size: 32),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '1,300',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6, left: 4),
                        child: Text(
                          'ml',
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Keep drinking to level up!',
                    style: TextStyle(color: PixelTheme.textDim, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          LinearProgressIndicator(
            value: 0.65,
            backgroundColor: Colors.white10,
            valueColor: AlwaysStoppedAnimation<Color>(PixelTheme.primaryNeon),
            minHeight: 12,
            borderRadius: BorderRadius.circular(6),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add, color: Colors.black),
              label: Text(
                'Log Water',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: PixelTheme.primaryNeon,
                shape:
                    RoundedRectanglePlatform.isAndroid
                        ? RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        )
                        : StadiumBorder(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
