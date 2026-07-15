import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/auth/custom_auth/auth_util.dart';

String? cepfuncional(String? cep) {
  if (cep == null) {
    return '';
  }
  return cep.replaceAll('-', '').replaceAll('.', '');
}

bool validarcpf(String cpf) {
// Remover caracteres indesejados

  cpf = cpf.replaceAll(RegExp(r'[^\d]'), '');
  //Remover hífen "-" e ponto "."
  cpf = cpf.replaceAll("-", "").replaceAll(".", "");
  if (cpf.length != 11) {
    return false;
  }

  // Verificar se todos os dígitos são iguais
  for (int i = 0; i < 10; i++) {
    if (new RegExp(r'^[$i]{11}$').hasMatch(cpf)) {
      return false;
    }
  }

  // Calcular o primeiro dígito verificador
  int sum = 0;
  for (int i = 0; i < 9; i++) {
    int weight = 10 - i;
    sum += int.parse(cpf[i]) * weight;
  }
  int firstCheckDigit = 11 - (sum % 11);
  if (firstCheckDigit >= 10) {
    firstCheckDigit = 0;
  }

  // Calcular o segundo dígito verificador
  sum = 0;
  for (int i = 0; i < 10; i++) {
    int weight = 11 - i;
    sum += int.parse(cpf[i]) * weight;
  }
  int secondCheckDigit = 11 - (sum % 11);
  if (secondCheckDigit >= 10) {
    secondCheckDigit = 0;
  }

  // Verificar se os dígitos verificadores calculados são iguais
  // aos dígitos verificadores fornecidos
  return (int.parse(cpf[9]) == firstCheckDigit) &&
      (int.parse(cpf[10]) == secondCheckDigit);
}

String? telefone(String? telefonevalida) {
  //Remover hífen "-" e ponto "."
  if (telefonevalida == null) {
    return '';
  }
  return telefonevalida
      .replaceAll('-', '')
      .replaceAll('.', '')
      .replaceAll('(', '')
      .replaceAll(')', '');
}

String? limpaCPF(String? limpaCpf) {
  //Remover hífen "-" e ponto "."
  if (limpaCpf == null) {
    return '';
  }
  return limpaCpf.replaceAll('-', '').replaceAll('.', '');
}

String primeironome(String nomecliente) {
  if (nomecliente.isEmpty) return '';
  return nomecliente.trim().split(' ')[0];
}

String formatarPreco(double? preco) {
  if (preco == null) {
    return 'R\$ 0,00';
  }

  // Converte para string com 2 casas decimais e troca o ponto pela vírgula
  String valorFormatado = preco.toStringAsFixed(2).replaceAll('.', ',');
  return '$valorFormatado';
}

String? calcularTotal(
  double preco,
  int quantidade,
) {
  final total = preco * quantidade;
  return 'R\$ ${total.toStringAsFixed(2).replaceAll('.', ',')}';
}

double calcularTotalValor(
  double precoAtual,
  int quantidade,
  double totalAtual,
) {
  double total = totalAtual + (precoAtual * quantidade);
  return double.parse(total.toStringAsFixed(2));
}

double retornoPreco(
  double preco,
  int quantidade,
) {
  double total = preco * quantidade;
  return double.parse(total.toStringAsFixed(2));
}
