LoadPackage("digraphs");
LoadPackage("grape");

DeclareGlobalFunction("LocallyTransitiveEnumerateAll");
InstallGlobalFunction(LocallyTransitiveEnumerateAll, function(left_valency)
    local adjacency_matrix, available_groups, biscets, chosen_subset, complement_gamma, double, element, existing_biscet, g, gamma, group_size, is_new_graph, neighbourhoods_on_the_right, number_of_left_vertices, number_of_vertices, matrix_col, matrix_row, subset_index, subset_stabiliser, subset_orbit;

    double := 2*left_valency;

    if double > 47 then
        Print("Degree larger than 47 is not supported!\n");
        return;
    fi;

    available_groups := AllTransitiveGroups(NrMovedPoints, double);
    # Print(Length(available_groups), "\n\n");
    neighbourhoods_on_the_right := Combinations([1..double], left_valency);
    biscets := [];
    for g in available_groups do
        group_size := Size(g);
        for subset_orbit in OrbitsDomain(g, neighbourhoods_on_the_right, OnSets) do
            number_of_left_vertices := Size(subset_orbit);
            if number_of_left_vertices < double then
                # Print("Too small!\n");
                continue;  # We do not want the left side to be smaller.
            fi;
            chosen_subset := subset_orbit[1];
            subset_stabiliser := Stabilizer(g, chosen_subset, OnSets);
            if Size(OrbitsDomain(subset_stabiliser, [1..double])) <> 2 then
                # Print("Unequal split.\n");
                continue;  # Graphs being BISCO means that there should be exactly two orbits.
            fi;
            # Now we need to ensure the graph is twin-free:
            if Intersection(Filtered(subset_orbit, x -> 1 in x)) <> [1] then
                # Print("Twins found, skip it.\n");
                continue;  # Bigger intersection means twins!
            fi;
            # If we got to this point, we have a twin-free, locally transitive, bipartite, and edge transive graph:
            number_of_vertices := double + number_of_left_vertices;
            adjacency_matrix := [];
            for matrix_row in [1..number_of_vertices] do
                adjacency_matrix[matrix_row] := ListWithIdenticalEntries(number_of_vertices, 0);
            od;
            # Now create the graph by the group acting on the edge connecting 1 and the identity coset.
            for subset_index in [1..number_of_left_vertices] do
                for element in subset_orbit[subset_index] do
                    # double = 2*left_valency -> this is the offset for the right-bipartition
                    adjacency_matrix[element][double+subset_index] := 1;
                    adjacency_matrix[double+subset_index][element] := 1;
                od;
            od;
            gamma := Graph(Group(()), [1..number_of_vertices], OnPoints, function(x,y) return adjacency_matrix[x][y]=1; end, true);
            if not IsConnectedGraph(gamma) then
                # Print("Not connected. Skip.\n");
                continue;  # Skip, we don't want disconnected.
            fi;
            # Create the bipartite complement:
            for matrix_row in [1..double] do
                for matrix_col in [double+1..number_of_vertices] do
                    adjacency_matrix[matrix_row][matrix_col] := 1 - adjacency_matrix[matrix_row][matrix_col];
                    adjacency_matrix[matrix_col][matrix_row] := 1 - adjacency_matrix[matrix_col][matrix_row];
                od;
            od;
            complement_gamma := Graph(Group(()), [1..number_of_vertices], OnPoints, function(x,y) return adjacency_matrix[x][y]=1; end, true);
            if not IsIsomorphicGraph(complement_gamma, gamma)  then
                # Print("Not BISCO. Skip.\n");
                continue;  # Skip, we want BISCO.
            fi;
            # If we're here, we know that this graph is BISCET.
            # Need to run a duplicate check:
            is_new_graph := true;
            for existing_biscet in biscets do
                if IsIsomorphicGraph(existing_biscet, gamma) then
                    # Print("Already known. Skip.\n");
                    is_new_graph := false;
                    break;  # Not new!
                fi;
            od;
            if is_new_graph then
                # Print("Found a new graph: Type (", left_valency, ", ", (gamma.order - 2*left_valency) / 2, ").\n");
                # Print("Found a new graph: ", Graph6String(Digraph(gamma)), "\n");
                Add(biscets, gamma);
            fi;
        od;
    od;
    # Sort the graphs so they are ordered based on the number of vertices:
    Sort(biscets, function(x,y) return x.order < y.order; end);
    Print("\n**********************************\n\nPrimitive BISCETs of type (", left_valency, ", k):\n\n");
    for gamma in biscets do
        # Print("Type (", left_valency, ", ", (gamma.order - 2*left_valency) / 2, ")\n");
        Print("Type (", left_valency, ", ", (gamma.order - 2*left_valency) / 2, "): ", Graph6String(Digraph(gamma)), "\n\n");
    od;
end);
