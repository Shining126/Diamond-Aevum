import '../../utils/plain_text.dart';

/// What a column can hold.
enum ImportField {
  date,
  amount,

  /// Registers with money in and money out in two columns.
  income,
  expense,
  type,
  category,
  subcategory,
  note,
  payee,
  currency,

  /// The amount turned into the main currency of the register.
  convertedAmount,
  convertedCurrency,
  fee,
  state,
  toAccount,

  /// Identifier written by this app's own export.
  categoryId,
}

/// Lowercase, without accents and punctuation: "Importo (EUR)" → "importo eur".
String importKey(String text) => plainText(text)
    .replaceAll(RegExp(r'[^\p{L}\p{N}#+-]+', unicode: true), ' ')
    .trim();

/// Column titles used by other apps and banks, in the languages of the app.
/// Separated by commas, without accents.
const Map<ImportField, String> _titles = <ImportField, String>{
  ImportField.date:
      'date,datetime,date time,timestamp,transaction date,booking date,started date,completed date,posting date,posted date,value date,trade date,day,when,created,'
          'data,data operazione,data contabile,data valuta,data movimento,data transazione,data ora,data e ora,data di inizio,data di completamento,giorno,'
          'fecha,fecha operacion,fecha valor,fecha contable,fecha de inicio,fecha de finalizacion,dia,'
          'date operation,date d operation,date de l operation,date de debut,date de fin,date de valeur,date comptable,jour,'
          'datum,buchungstag,buchungsdatum,wertstellung,valutadatum,umsatzdatum,tag,startdatum,abschlussdatum,'
          'data operatiunii,data tranzactiei,data inregistrarii,ziua,'
          'дата,дата операции,дата платежа,дата и время,день,дата транзакцiї,дата транзакції,дата операції,'
          'data da operacao,data da transacao,data do movimento,data valor,'
          'boekdatum,transactiedatum,rentedatum,dag,'
          'data transakcji,data operacji,data ksiegowania,data waluty,dzien,'
          'tarih,islem tarihi,gun,ημερομηνια,ημερομηνια συναλλαγης,period,periodo',
  ImportField.amount:
      'amount,value,sum,total,price,cost,money,transaction amount,net amount,gross amount,amount 1,'
          'importo,ammontare,valore,totale,somma,prezzo,costo,cifra,'
          'importe,monto,cantidad,valor,precio,coste,'
          'montant,somme,prix,valeur,'
          'betrag,summe,preis,wert,umsatz,'
          'suma,valoare,pret,'
          'сумма,сумма операции,сумма платежа,стоимость,цена,итого,сума,вартiсть,вартість,цiна,ціна,разом,'
          'quantia,montante,preco,custo,'
          'bedrag,prijs,waarde,totaal,kwota,cena,wartosc,razem,'
          'tutar,miktar,toplam,fiyat,ποσο,συνολο,αξια,τιμη',
  ImportField.income:
      'income,income amount,amount income,inflow,credit,credit amount,money in,paid in,deposit,deposits,in,received,'
          'entrata,entrate,accredito,accrediti,avere,ricavi,ricavo,incasso,incassi,'
          'ingreso,ingresos,abono,abonos,haber,'
          'revenu,revenus,entree,entrees,recette,recettes,'
          'einnahme,einnahmen,gutschrift,haben,eingang,'
          'venit,venituri,incasari,'
          'доход,доходы,приход,поступление,поступления,зачисление,дохiд,дохід,доходи,надходження,'
          'receita,receitas,entrada,entradas,credito,'
          'inkomsten,inkomen,bij,przychod,przychody,wplyw,wplywy,uznania,'
          'gelir,gelirler,alacak,εσοδο,εσοδα,πιστωση',
  ImportField.expense:
      'expense,expenses,expense amount,amount expense,outflow,debit,debit amount,money out,paid out,withdrawal,withdrawals,out,spent,spending,'
          'uscita,uscite,addebito,addebiti,dare,spesa,spese,'
          'gasto,gastos,cargo,cargos,debe,egreso,egresos,'
          'depense,depenses,sortie,sorties,'
          'ausgabe,ausgaben,lastschrift,soll,ausgang,'
          'cheltuiala,cheltuieli,plati,'
          'расход,расходы,списание,списания,трата,траты,витрата,витрати,видаток,'
          'despesa,despesas,saida,saidas,debito,'
          'uitgave,uitgaven,af,wydatek,wydatki,obciazenia,rozchod,'
          'gider,giderler,harcama,borc,εξοδο,εξοδα,χρεωση',
  ImportField.type:
      'type,transaction type,type of category,kind,direction,income expense,expense income,debit credit,credit debit,'
          'tipo,tipologia,tipo movimento,tipo operazione,tipo transazione,entrata uscita,'
          'tipo de movimiento,tipo de transaccion,movimiento,'
          'type d operation,type de transaction,sens,'
          'typ,art,buchungsart,transaktionstyp,umsatzart,'
          'tip,tipul,tip tranzactie,'
          'тип,тип операции,вид,тип транзакцiї,тип транзакції,тип операції,'
          'tipo de transacao,af bij,soort,rodzaj,typ transakcji,rodzaj transakcji,'
          'tur,islem turu,τυπος,ειδος',
  ImportField.category:
      'category,category name,main category,to category,to account to category,categories,group,'
          'categoria,nome categoria,categoria principale,categorie,'
          'nombre categoria,rubro,kategorie,hauptkategorie,rubrik,'
          'категория,категории,категорiя,категорія,'
          'categoria principal,rubriek,kategoria,kategori,κατηγορια',
  ImportField.subcategory:
      'subcategory,sub category,sottocategoria,subcategoria,sous categorie,unterkategorie,subcategorie,'
          'подкатегория,пiдкатегорiя,підкатегорія,podkategoria,alt kategori,υποκατηγορια',
  ImportField.note:
      'note,notes,description,memo,comment,comments,details,title,name,item,what,reference,'
          'nota,descrizione,causale,commento,dettagli,titolo,oggetto,voce,nome,descrizione operazione,motivo,'
          'notas,descripcion,concepto,comentario,detalle,detalles,titulo,'
          'libelle,commentaire,detail,intitule,motif,remarque,'
          'notiz,notizen,beschreibung,verwendungszweck,kommentar,buchungstext,bezeichnung,titel,bemerkung,'
          'descriere,detalii,comentariu,mentiuni,'
          'описание,комментарий,примечание,заметка,заметки,название,назначение платежа,опис,коментар,примiтка,примітка,нотатка,'
          'descricao,observacao,observacoes,historico,'
          'omschrijving,opmerking,notitie,mededelingen,opis,notatka,komentarz,tytul,'
          'aciklama,notlar,baslik,περιγραφη,σημειωση,σημειωσεις,αιτιολογια,σχολιο,σχολια',
  ImportField.payee:
      'payee,merchant,merchant name,store,shop,place,counterparty,recipient,beneficiary,vendor,'
          'beneficiario,esercente,negozio,controparte,luogo,destinatario,ordinante,'
          'comercio,tienda,beneficiaire,commercant,magasin,'
          'empfanger,handler,geschaft,zahlungsempfanger,auftraggeber beneficiar,beneficiar,comerciant,magazin,'
          'получатель,магазин,продавец,контрагент,отримувач,одержувач,'
          'comerciante,loja,begunstigde,naam omschrijving,winkel,odbiorca,sklep,kontrahent,'
          'alici,magaza,isyeri,δικαιουχος,καταστημα,εμπορος',
  ImportField.currency:
      'currency,currency code,transaction currency,valuta,divisa,moneda,devise,monnaie,wahrung,waehrung,'
          'валюта,moeda,munt,waluta,para birimi,doviz,νομισμα',
  ImportField.convertedAmount:
      'converted amount,amount in main currency,amount in default currency,amount in account currency,amount in base currency,native amount,base amount,'
          'importo convertito,importe convertido,montant converti,umgerechneter betrag,suma convertita',
  ImportField.convertedCurrency:
      'converted currency,main currency,base currency,native currency',
  ImportField.fee:
      'fee,fees,commission,commissione,commissioni,comision,comisiones,frais,gebuhr,gebuhren,comision,'
          'комиссия,комiсiя,комісія,taxa,tarifa,kosten,oplata,prowizja,komisyon,ucret,προμηθεια',
  ImportField.state:
      'state,status,transaction status,stato,estado,statut,etat,stare,статус,состояние,стан,durum,κατασταση',
  ImportField.toAccount:
      'to account,to wallet,destination account,transfer account,conto di destinazione,cuenta de destino,compte de destination,zielkonto',
  ImportField.categoryId: 'categoryid',
};

final Map<String, ImportField> _fieldByTitle = <String, ImportField>{
  for (final MapEntry<ImportField, String> e in _titles.entries)
    for (final String title in e.value.split(',')) title: e.key,
};

/// Titles that contain a known word but mean something else.
final RegExp _otherTitle = RegExp(
  r'(^| )(balance|saldo|solde|kontostand|sold|остаток|баланс|залишок|bakiye|υπολοιπο|account number|iban|bic|tax|iva|vat|id|uuid|time|ora|hora|heure|uhrzeit)( |$)',
);

/// Which field a column title stands for. [certain] is `false` when only a part
/// of the title was recognised, as in "Amount spent in EUR".
({ImportField field, bool certain})? fieldForTitle(String title) {
  final String key = importKey(title);
  if (key.isEmpty || key.length > 60) return null;
  final ImportField? exact = _fieldByTitle[key];
  if (exact != null) return (field: exact, certain: true);
  if (_otherTitle.hasMatch(key)) return null;
  // The longest title found at the start or at the end wins.
  ImportField? best;
  int length = 0;
  final List<String> words = key.split(' ');
  for (int n = words.length - 1; n > 0; n--) {
    for (final String part in <String>[
      words.take(n).join(' '),
      words.skip(words.length - n).join(' '),
    ]) {
      final ImportField? f = _fieldByTitle[part];
      if (f != null && part.length > length && part.length > 2) {
        best = f;
        length = part.length;
      }
    }
    if (best != null) break;
  }
  return best == null ? null : (field: best, certain: false);
}

enum ImportWord { income, expense, transfer }

const Map<ImportWord, String> _words = <ImportWord, String>{
  ImportWord.income:
      'income,incomes,in,inflow,credit,cr,deposit,revenue,earning,earnings,+,entrata,entrate,accredito,avere,ricavo,ricavi,ingreso,ingresos,abono,haber,'
          'revenu,revenus,entree,recette,recettes,einnahme,einnahmen,gutschrift,haben,venit,venituri,'
          'доход,доходы,приход,дохiд,дохід,доходи,надходження,receita,receitas,entrada,credito,inkomsten,inkomen,bij,'
          'przychod,przychody,wplyw,gelir,gelirler,εσοδο,εσοδα,πιστωση',
  ImportWord.expense:
      'expense,expenses,out,outflow,debit,dr,withdrawal,spending,payment,purchase,-,uscita,uscite,addebito,dare,spesa,spese,gasto,gastos,cargo,egreso,debe,'
          'depense,depenses,sortie,ausgabe,ausgaben,lastschrift,soll,cheltuiala,cheltuieli,'
          'расход,расходы,трата,витрата,витрати,видаток,despesa,despesas,saida,debito,uitgave,uitgaven,af,'
          'wydatek,wydatki,gider,giderler,harcama,εξοδο,εξοδα,χρεωση',
  ImportWord.transfer:
      'transfer,transfers,transfer out,transfer in,account transfer,trasferimento,trasferimenti,giroconto,transferencia,traspaso,transfert,virement interne,umbuchung,ubertrag,'
          'перевод,переводы,переказ,перекази,overboeking,overschrijving,przelew wlasny,przelew wewnetrzny,transferencia interna,transferul,virament intern,μεταφορα',
};

final Map<String, ImportWord> _wordMeaning = <String, ImportWord>{
  for (final MapEntry<ImportWord, String> e in _words.entries)
    for (final String w in e.value.split(',')) w: e.key,
};

ImportWord? importWord(String text) => _wordMeaning[importKey(text)];

/// States of movements that never happened, or have not yet.
final RegExp unfinishedState = RegExp(
  r'^(pending|reverted|declined|failed|cancell?ed|rejected|scheduled|planned|expired|'
  r'in sospeso|in attesa|annullat[oa]|rifiutat[oa]|stornat[oa]|pendiente|cancelad[oa]|rechazad[oa]|'
  r'en attente|annulee?|refusee?|ausstehend|storniert|abgelehnt|fehlgeschlagen|'
  r'in asteptare|anulata?|respinsa?|отменен[оа]?|отклонен[оа]?|в обработке|скасовано|вiдхилено|відхилено|'
  r'pendente|cancelada|geannuleerd|geweigerd|oczekujaca|anulowana|odrzucona|beklemede|iptal edildi|reddedildi)',
);

/// Common names of categories, by the identifier of the built-in one they
/// match. Those the app itself shows, in every language, are added to these.
const Map<String, String> kCategoryAliases = <String, String>{
  'exp_groceries':
      'food,food drink,food drinks,food dining,food & drink,groceries,grocery,supermarket,eating,meals,alimentari,cibo,spesa alimentare,supermercato,alimentacion,comida,supermercado,'
          'alimentation,courses,nourriture,supermarche,lebensmittel,essen,supermarkt,alimente,mancare,продукты,еда,питание,продукти,їжа,їжа та напої,'
          'alimentacao,mercado,boodschappen,eten,jedzenie,zywnosc,zakupy spozywcze,market,yemek,gida,τροφιμα,φαγητο',
  'exp_home':
      'home,house,housing,rent,household,utilities,bills,casa,affitto,bollette,utenze,hogar,vivienda,alquiler,facturas,'
          'maison,logement,loyer,factures,haus,wohnung,wohnen,miete,locuinta,chirie,utilitati,facturi,дом,жилье,аренда,коммунальные платежи,дiм,дім,житло,'
          'moradia,aluguel,renda,contas,huis,wonen,huur,dom,mieszkanie,czynsz,rachunki,ev,kira,faturalar,σπιτι,ενοικιο,λογαριασμοι',
  'exp_leisure':
      'leisure,entertainment,fun,hobby,hobbies,restaurants,restaurant,eating out,dining,cafe,bar,travel,holiday,vacation,sport,sports,svago,tempo libero,divertimento,ristoranti,ristorante,viaggi,viaggio,vacanze,'
          'ocio,entretenimiento,restaurantes,viajes,loisirs,sorties,voyages,freizeit,unterhaltung,reisen,urlaub,timp liber,distractie,restaurante,calatorii,vacanta,'
          'развлечения,отдых,рестораны,кафе,путешествия,розваги,вiдпочинок,відпочинок,подорожi,подорожі,lazer,viagens,vrije tijd,uitgaan,reizen,rozrywka,restauracje,podroze,eglence,seyahat,restoran,ψυχαγωγια,ταξιδια,εστιατορια',
  'exp_health':
      'health,healthcare,medical,medicine,doctor,pharmacy,salute,sanita,farmacia,medico,salud,sante,medecin,pharmacie,gesundheit,arzt,apotheke,sanatate,medicamente,'
          'здоровье,медицина,аптека,здоров я,saude,gezondheid,zorg,apotheek,zdrowie,lekarz,apteka,saglik,eczane,υγεια,φαρμακειο',
  'exp_shopping':
      'shopping,clothes,clothing,acquisti,abbigliamento,vestiti,compras,ropa,achats,vetements,shopping,einkaufen,kleidung,cumparaturi,haine,imbracaminte,'
          'покупки,одежда,одяг,roupas,winkelen,kleding,zakupy,ubrania,alisveris,giyim,αγορες,ρουχα',
  'exp_transport':
      'transport,transportation,transit,public transport,car,auto,taxi,parking,trasporti,trasporto,macchina,automobile,parcheggio,transporte,coche,transports,voiture,verkehr,auto transport,'
          'transport public,masina,транспорт,машина,авто,автомобиль,такси,таксi,таксі,carro,vervoer,samochod,ulasim,araba,μεταφορες,αυτοκινητο',
  'exp_fuel':
      'fuel,gas,petrol,gasoline,carburante,benzina,combustible,gasolina,carburant,essence,kraftstoff,tanken,benzin,combustibil,motorina,топливо,бензин,пальне,паливо,combustivel,brandstof,benzine,paliwo,yakit,καυσιμα,βενζινη',
  'exp_study':
      'education,study,school,books,university,studio,istruzione,scuola,libri,universita,educacion,estudios,escuela,etudes,ecole,bildung,schule,studium,educatie,scoala,studii,'
          'образование,учеба,школа,книги,освiта,освіта,навчання,educacao,estudos,escola,onderwijs,studie,edukacja,szkola,egitim,okul,εκπαιδευση,σπουδες',
  'exp_gifts':
      'gifts,gift,donations,charity,regali,regalo,donazioni,beneficenza,regalos,donaciones,cadeaux,cadeau,dons,geschenke,spenden,cadouri,donatii,подарки,подарок,подарунки,presentes,doacoes,geschenken,cadeaus,prezenty,darowizny,hediye,hediyeler,δωρα',
  'exp_beauty':
      'beauty,personal care,hairdresser,bellezza,cura personale,parrucchiere,belleza,cuidado personal,peluqueria,beaute,coiffeur,schonheit,friseur,frumusete,coafor,красота,краса,beleza,verzorging,kapper,uroda,fryzjer,guzellik,kuafor,ομορφια',
  'exp_work': 'work,business,office,lavoro,ufficio,trabajo,travail,arbeit,munca,работа,робота,trabalho,werk,praca,is,εργασια',
  'inc_salary':
      'salary,wage,wages,paycheck,pay,job,stipendio,salario,paga,busta paga,nomina,sueldo,salaire,paie,gehalt,lohn,salariu,зарплата,заработная плата,заробiтна плата,заробітна плата,ordenado,salaris,loon,pensja,wynagrodzenie,wyplata,maas,μισθος',
  'inc_gifts': 'gifts,gift,regali,regalo,regalos,cadeaux,geschenke,cadouri,подарки,подарунки,presentes,geschenken,prezenty,hediye,δωρα',
  'inc_refunds': 'refund,refunds,cashback,rimborso,rimborsi,reembolso,reembolsos,remboursement,remboursements,erstattung,ruckerstattung,rambursare,rambursari,возврат,повернення,terugbetaling,zwrot,zwroty,iade,επιστροφη',
  'inc_investments': 'investment,investments,interest,dividends,dividend,investimenti,interessi,dividendi,inversiones,intereses,investissements,interets,zinsen,dividenden,investitii,dobanda,инвестиции,проценты,iнвестицiї,інвестиції,investimentos,juros,beleggingen,rente,inwestycje,odsetki,yatirim,faiz,επενδυσεις,τοκοι',
  'inc_sales': 'sales,sale,selling,vendite,vendita,ventas,venta,ventes,vente,verkauf,verkaufe,vanzari,продажи,продажа,продажi,продажі,vendas,verkoop,sprzedaz,satis,πωλησεις',
  'inc_bonus': 'bonus,premi,premio,prime,pramie,премия,премiя,премія,premia,prim,ikramiye',
  'inc_rent': 'rental income,rent,affitti,affitto,alquiler,loyer,miete,chirie,аренда,оренда,huur,najem,kira,ενοικιο',
};
