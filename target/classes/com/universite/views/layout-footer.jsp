    </main><!-- /page-content -->
</div><!-- /main-content -->

<script>
// Fermer les alertes auto
document.querySelectorAll('.alert[data-auto-close]').forEach(el => {
    setTimeout(() => el.style.display = 'none', 4000);
});
</script>
</body>
</html>
