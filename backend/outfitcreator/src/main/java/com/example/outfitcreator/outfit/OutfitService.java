package com.example.outfitcreator.outfit;

import java.util.List;

public interface OutfitService {
    Outfit getItem(Long id);

    Outfit createItem(Outfit request);

    List<Outfit> getAll();
}
