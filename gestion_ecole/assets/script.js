document.querySelectorAll("a[href*='supprimer']").forEach(link=> {
	link.addEventListener("click", function (e) {
		if (!confirm("Voulez-vous vraiment supprimer cet élève ?")) {
			e.preventDefault();
		}
		
	});
});