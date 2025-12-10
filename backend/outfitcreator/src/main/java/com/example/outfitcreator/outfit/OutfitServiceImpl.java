package com.example.outfitcreator.outfit;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class OutfitServiceImpl implements  OutfitService{


    @Autowired
    OutfitRepository outfitRepository;

    @Override
    public Outfit getItem(Long id) {
        return this.outfitRepository.findById(id).orElse(new Outfit());
    }

    @Override
    public Outfit createItem(Outfit request) {
        return this.outfitRepository.save(request);
    }

    @Override
    public List<Outfit> getAll() {
        return this.outfitRepository.findAll();
    }
}
