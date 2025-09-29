import 'package:flutter/material.dart';
import 'package:todo_app/constants/colors.dart';

class SearchBox extends StatefulWidget {
  const SearchBox({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SearchBoxState createState() => _SearchBoxState();
}

class _SearchBoxState extends State<SearchBox> {
  final FocusNode _focusNode = FocusNode();

  double defaultWidth = 48;
  double _width = 48; // Initial width of the search box

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        // Expand to full width when focused, and revert on unfocus
        _width = _focusNode.hasFocus
            ? MediaQuery.of(context).size.width * 0.8
            : defaultWidth;
      });
    });
  }

  void _expandBox() async {
    // await Future.delayed(const Duration(milliseconds: 200));

    setState(() {
      _focusNode.requestFocus(); // Expand to longer width
    });
  }

  void _clearSearch() {
    setState(() {
      _focusNode.unfocus(); // Contract back to initial width
    });
  }

  @override
  Widget build(BuildContext context) {
    _expandBox();

    return AnimatedContainer(
      // margin: const EdgeInsets.symmetric(horizontal: 16),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutSine,
      width: _width,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: textField(),
          ),
          if (_width > 130) // Show the clear icon only when expanded
            clearSearch(),
        ],
      ),
    );
  }

  TextField textField() {
    return TextField(
      focusNode: _focusNode,
      decoration: const InputDecoration(
        prefixIcon: Padding(
          padding: EdgeInsets.only(right: 4),
          child: Icon(Icons.search, color: Colors.black, size: 20),
        ),
        prefixIconConstraints: BoxConstraints(maxHeight: 20, minWidth: 20),
        border: InputBorder.none,
        hintText: "Search",
        hintStyle: TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
      style: const TextStyle(fontWeight: FontWeight.bold),
    );
  }

  IconButton clearSearch() {
    return IconButton(
      highlightColor: appBarColor,
      icon: const Icon(Icons.clear, color: Colors.black, size: 20),
      onPressed: _clearSearch, // Clear and contract
    );
  }
}
