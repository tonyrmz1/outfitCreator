package com.example.outfitcreator.outfit;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("api/outfit")
public class OutifitController {

    @Autowired
    private OutfitService outfitService;


    @GetMapping("/{id}")
    public Outfit getItem(@PathVariable Long id){
        return this.outfitService.getItem(id);
    }

    @PostMapping
    public Outfit createItem(@RequestBody Outfit request) {
        return this.outfitService.createItem(request);
    }

    @GetMapping("/all")
    public List<Outfit> getAll() {
        return this.outfitService.getAll();
    }
}
