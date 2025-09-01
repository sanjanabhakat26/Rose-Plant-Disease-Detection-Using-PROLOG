% Facts: symptom, disease, and cure relationships
symptom(black_spots_on_leaves, black_spot).
symptom(powdery_white_coating, powdery_mildew).
symptom(yellowing_and_wilting_leaves, downy_mildew).
symptom(brown_or_black_cankers_on_stems, stem_canker).
symptom(white_cottony_mass_on_stems, botrytis_blight).
symptom(bumps_and_galls_on_roots_or_stems, crown_gall).
symptom(yellowing_stunted_growth_curled_leaves, rose_rosette_disease).
symptom(yellow_or_orange_powdery_spots, rose_rust).
symptom(leaf_blisters_or_distorted_leaves, leaf_blister).
symptom(circular_ring_spots, cercospora_leaf_spot).
% Diseases and their corresponding cures
cure(black_spot, prune_affected_leaves_and_apply_fungicide).
cure(powdery_mildew, apply_sulfur_based_fungicide).
cure(downy_mildew, improve_drainage_and_apply_copper_fungicide).
cure(stem_canker, prune_infected_canes_and_sterilize_tools).
cure(botrytis_blight, remove_infected_parts_and_reduce_humidity).
cure(crown_gall, remove_and_destroy_infected_plants).
cure(rose_rosette_disease, remove_and_destroy_infected_plants).
cure(rose_rust, remove_affected_leaves_and_use_sulfur_fungicide).
cure(leaf_blister, use_insecticidal_soap).
cure(cercospora_leaf_spot, prune_affected_areas_and_apply_fungicide).
diagnose(Symptom, Disease) :- symptom(Symptom, Disease).
treat(Disease, Cure) :- cure(Disease, Cure).
% Simple user interaction to diagnose and provide a cure
rose_diagnosis :-
    write('Enter the observed symptom: '), nl,
    read(Symptom),
    ( diagnose(Symptom, Disease) ->
        format('The probable disease is: ~w~n', [Disease]),
        treat(Disease, Cure),
        format('Suggested treatment: ~w~n', [Cure])
    ;   write('No known disease found for the given symptom.'), nl
    ).
