import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_theme.dart';
import 'package:hexa_mobile_kit/screens/authentication/splash_screen.dart';
import 'package:hexa_mobile_kit/screens/authentication/onboarding_screen.dart';
import 'package:hexa_mobile_kit/screens/authentication/login_screen.dart';
import 'package:hexa_mobile_kit/screens/authentication/cadastro_screen.dart';
import 'package:hexa_mobile_kit/screens/authentication/recuperar_senha_screen.dart';
import 'package:hexa_mobile_kit/screens/authentication/notificacoes_screen.dart';
import 'package:hexa_mobile_kit/screens/home/home_screen.dart';
import 'package:hexa_mobile_kit/screens/dashboard/dashboard_screen.dart';
import 'package:hexa_mobile_kit/screens/navigation/bottom_navigation_screen.dart';
import 'package:hexa_mobile_kit/screens/profile/perfil_screen.dart';
import 'package:hexa_mobile_kit/screens/profile/configuracoes_screen.dart';
import 'package:hexa_mobile_kit/screens/management/listagem_screen.dart';
import 'package:hexa_mobile_kit/screens/management/detalhes_screen.dart';
import 'package:hexa_mobile_kit/screens/management/novo_registro_screen.dart';
import 'package:hexa_mobile_kit/screens/management/editar_registro_screen.dart';
import 'package:hexa_mobile_kit/screens/management/filtros_screen.dart';
import 'package:hexa_mobile_kit/screens/financial/resumo_financeiro_screen.dart';
import 'package:hexa_mobile_kit/screens/financial/relatorios_screen.dart';
import 'package:hexa_mobile_kit/screens/estados/lista_vazia_screen.dart';
import 'package:hexa_mobile_kit/screens/estados/erro_generico_screen.dart';
import 'package:hexa_mobile_kit/showcase/screen_gallery.dart';

void main() {
  runApp(const HexaMobileKitApp());
}

class HexaMobileKitApp extends StatelessWidget {
  const HexaMobileKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HEXA+ Mobile UI Kit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      initialRoute: '/gallery',
      routes: {
        '/gallery': (context) => const ScreenGallery(),
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/cadastro': (context) => const CadastroScreen(),
        '/recuperar-senha': (context) => const RecuperarSenhaScreen(),
        '/notificacoes': (context) => const NotificacoesScreen(),
        '/home': (context) => const HomeScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/bottom-navigation': (context) => const BottomNavigationScreen(),
        '/perfil': (context) => const PerfilScreen(),
        '/configuracoes': (context) => const ConfiguracoesScreen(),
        '/listagem': (context) => const ListagemScreen(),
        '/detalhes': (context) => const DetalhesScreen(),
        '/novo-registro': (context) => const NovoRegistroScreen(),
        '/editar-registro': (context) => const EditarRegistroScreen(),
        '/filtros': (context) => const FiltrosScreen(),
        '/resumo-financeiro': (context) => const ResumoFinanceiroScreen(),
        '/relatorios': (context) => const RelatoriosScreen(),
        '/lista-vazia': (context) => const ListaVaziaScreen(),
        '/erro-generico': (context) => const ErroGenericoScreen(),
      },
    );
  }
}