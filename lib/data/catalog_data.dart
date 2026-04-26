import '../models/catalog_item.dart';

enum CatalogLoadMode { data, loading, empty, error }

const catalogItems = [
  CatalogItem(
    id: '100',
    title: 'Wireless Headphones',
    subtitle: 'Noise canceling',
    price: 129.0,
  ),
  CatalogItem(
    id: '101',
    title: 'Smart Watch',
    subtitle: 'Fitness + sleep',
    price: 199.0,
  ),
  CatalogItem(
    id: '102',
    title: 'Portable Speaker',
    subtitle: 'Water resistant',
    price: 89.0,
  ),
  CatalogItem(
    id: '103',
    title: 'Laptop Stand',
    subtitle: 'Adjustable aluminum',
    price: 49.0,
  ),
  CatalogItem(
    id: '104',
    title: 'Mechanical Keyboard',
    subtitle: 'Tactile switches',
    price: 139.0,
  ),
  CatalogItem(
    id: '105',
    title: 'Ergonomic Mouse',
    subtitle: 'Vertical design',
    price: 79.0,
  ),
];
