import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: NavBarWithHoverMenu(),
    debugShowCheckedModeBanner: false,
  ));
}

class NavBarWithHoverMenu extends StatefulWidget {
  @override
  _NavBarWithHoverMenuState createState() => _NavBarWithHoverMenuState();
}

class _NavBarWithHoverMenuState extends State<NavBarWithHoverMenu> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isHovering = false;

  void _showServicesMenu() {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: 150,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0.0, 40.0),
          child: MouseRegion(
            onEnter: (_) => _onHoverChanged(true),
            onExit: (_) => _onHoverChanged(false),
            child: Material(
              elevation: 5,
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMenuItem("Web Development"),
                  _buildMenuItem("App Development"),
                  _buildMenuItem("Marketing"),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _hideServicesMenu() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _onHoverChanged(bool hovering) {
    setState(() {
      _isHovering = hovering;
    });

    if (!hovering) {
      Future.delayed(Duration(milliseconds: 200), () {
        if (!_isHovering) {
          _hideServicesMenu();
        }
      });
    }
  }

  Widget _buildMenuItem(String title) {
    return InkWell(
      onTap: () {
        print("Tapped on $title");
        _hideServicesMenu();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Text(title, style: TextStyle(fontSize: 16)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.blue.shade700,
            height: 60,
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              children: [
                _navButton("Home"),
                SizedBox(width: 20),
                _navButton("About"),
                SizedBox(width: 20),
                CompositedTransformTarget(
                  link: _layerLink,
                  child: MouseRegion(
                    onEnter: (_) {
                      _onHoverChanged(true);
                      _showServicesMenu();
                    },
                    onExit: (_) => _onHoverChanged(false),
                    child: Text(
                      "Services",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        decoration: _isHovering
                            ? TextDecoration.underline
                            : TextDecoration.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                _navButton("Contact"),
              ],
            ),
          ),
          Expanded(child: Center(child: Text("Main Content Here"))),
        ],
      ),
    );
  }

  Widget _navButton(String title) {
    return TextButton(
      onPressed: () {
        print("Navigated to $title");
      },
      child: Text(
        title,
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}
