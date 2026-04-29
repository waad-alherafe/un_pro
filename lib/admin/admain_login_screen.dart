import 'package:flutter/material.dart';
import 'package:un_project/services/login_admin_service.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  bool _isLoading = false;
  bool _codeSent = false;
  String? _phoneError;
  String? _codeError;

  void _sendVerificationCode() async {
    if (_phoneController.text.isEmpty) {
      setState(() => _phoneError = 'الرجاء إدخال رقم الهاتف');
      return;
    }

    setState(() {
      _isLoading = true;
      _phoneError = null;
    });

    try {
      final message = await LoginAdminService.login(_phoneController.text);

      setState(() {
        _codeSent = true;
      });

      _showMessage(message);
    } catch (e) {
      _showMessage('فشل إرسال الكود');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _verifyCode() async {
    if (_codeController.text.length != 6) {
      setState(() => _codeError = 'الكود يجب أن يكون 6 أرقام');
      return;
    }

    setState(() {
      _isLoading = true;
      _codeError = null;
    });

    try {
      final res = await LoginAdminService.verifyOtp(
        phone: _phoneController.text,
        otp: _codeController.text,
      );

      _showMessage(res.message);

      // مثال انتقال
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (_) => const AdminDashboard()),
      // );
    } catch (e) {
      _showMessage('الكود غير صحيح');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF2196F3),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings,
                    color: Colors.white,
                    size: 60,
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  'Admin Login',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2196F3),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'تسجيل دخول المشرف عبر واتساب',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),

                const SizedBox(height: 50),

                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  enabled: !_codeSent,
                  decoration: InputDecoration(
                    labelText: 'رقم الهاتف',
                    hintText: '953707821',
                    prefixIcon: const Icon(
                      Icons.phone_android,
                      color: Color(0xFF2196F3),
                    ),
                    suffixIcon: _codeSent
                        ? const Icon(Icons.check_circle, color: Colors.green)
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    errorText: _phoneError,
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  onChanged: (value) {
                    if (_phoneError != null) {
                      setState(() {
                        _phoneError = null;
                      });
                    }
                  },
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading || _codeSent
                        ? null
                        : _sendVerificationCode,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2196F3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            _codeSent ? 'تم الإرسال' : 'إرسال الكود',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),

                if (_codeSent) ...[
                  const SizedBox(height: 40),

                  TextField(
                    controller: _codeController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'الكود',
                      hintText: 'أدخل الكود المكون من 6 أرقام',
                      prefixIcon: const Icon(
                        Icons.lock,
                        color: Color(0xFF2196F3),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      errorText: _codeError,
                      filled: true,
                      fillColor: Colors.grey.shade50,
                    ),
                    onChanged: (value) {
                      if (_codeError != null) {
                        setState(() {
                          _codeError = null;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _verifyCode,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'تحقق من الكود',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
