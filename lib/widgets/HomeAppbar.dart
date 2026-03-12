import 'package:flutter/material.dart';

class HomeAppbar extends StatefulWidget {

  final Function(String) onSearch;
  final Function(String) onFilter;

  const HomeAppbar({
    super.key,
    required this.onSearch,
    required this.onFilter,
  });

  @override
  State<HomeAppbar> createState() => HomeAppbarState();
}

class HomeAppbarState extends State<HomeAppbar>{

  TextEditingController controller = TextEditingController();
  String selectedFilter = "All";

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// SEARCH
        TextField(
          controller: controller,
          cursorHeight: 20,

          onChanged: (value){
            widget.onSearch(value);
          },

          decoration: InputDecoration(
            hintText: "Search ambiences...",
            prefixIcon: const Icon(Icons.search),

            suffixIcon: IconButton(
              onPressed: (){
                controller.clear();
                widget.onSearch("");
              },
              icon: const Icon(Icons.clear),
            ),

            filled: true,
            fillColor: const Color(0xFFF1F4F6),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 12),

        /// FILTERS
        Row(
          children: [
            filterChip("All"),
            const SizedBox(width: 8),
            filterChip("Focus"),
            const SizedBox(width: 8),
            filterChip("Calm"),
            const SizedBox(width: 8),
            filterChip("Sleep"),
            const SizedBox(width: 8),
            filterChip("Reset"),
          ],
        ),
      ],
    );
  }

  Widget filterChip(String label) {

    final selected = selectedFilter == label;

    return GestureDetector(
      onTap: (){
        setState(() {
          selectedFilter = label;
        });

        widget.onFilter(label);
      },

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),

        decoration: BoxDecoration(
          color: selected ? Colors.blue : const Color(0xFFF1F4F6),
          borderRadius: BorderRadius.circular(8),
        ),

        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}