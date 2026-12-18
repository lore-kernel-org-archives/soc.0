Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616131;
	b=ECmL830BI3bWy/fJhKG1whBfd6yR/Md8K6XfairCspUlZuAq4KXXhq7tAjI6vcqMyWTn
	 usF8ZtYx9u7hI9lrV1vJlkPzv7b9vH6nQ1PC3O8avnJj9XKllgaXNjv9fQ2ZqYEDMV21z
	 kd/cSuMLQoyFho9SP5qGmVzvnLQsSk/wE29RS/nJiT0JNRQ8kAx88BBISrxW42YDll7QL
	 gyd6qJQO30cgf6+IEhA6M8gtHg13hiV1yFVKWkzBRpN2GgseaN7UVVskFJhWio13z2wWY
	 00YgZhl8csKUSC1MekNymfblgLVa4DqxSlcJ65GiX2VcZU/ix/Pe13eYOvr55F8FI3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
	b=jyZ3BRDiHtLO5RPYolZY40RRhCg4tvbliZAtBd6hyqI9Gn5puhb5kbHbtpGxM6dMCwbT
	 rND0wywbtTI79hc6VWvNnIk9Hts8lXRVscLcowAqQj0FytNhIcTK2mGBZHKzQfgmWFGqh
	 rClcmK1XsujRUumAq//uzdp/vkIVovjyxcG+ZRT+EMaBWGAqmMvYtGxJ+iBGY3NhOiwNC
	 G6Gvx5gmOm3L++lyjEYQ4xn6YJUHU+FOIxLghlhUKiPB9raLRDIMRraI9W6FCRiMkQJLE
	 a/j7zWlALtTyLt39wyMoySm3qWY3NgX8VvsCHonjPwkvuoFS40Zk5YwgasCac1UKjOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=irIrbN5T;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E2F606A337
	for <soc@lists.linux.dev>; Fri, 18 Dec 2026 17:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E2F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=irIrbN5T
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso943329a12.3
        for <soc@lists.linux.dev>; Fri, 18 Dec 2026 09:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616130; x=1798220930; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
        b=irIrbN5TdccoB97A2Qq62iIpu7Xbb6JgOakiDEQboBRON9xNdUuBasgwydm9w968rt
         vC4HgKurKeLzuiT+SfFkEh/GF90lB5QG/qTk+PLoC/ye2+pgzrwPzbafxtsL9zHTQBIv
         m+sr5dJea6/RukidJ65O1O74JtL1JwaMTqJTb3nDiL/3WlMKN4MLiuhWtqfJ0C2D3rdE
         HrCYZk6UDOTXaQwkr54Jc2KarYFCQJ/6q+XGE9a2bCs5fXcfLj048DNe7j0e/0HOnuUC
         x9PH32qgFiPg8PZkasYhjvpmo95GtIRokPu7WKZeWPNKBBXCaQYB4wABIA+lkrhO7U0t
         waNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616130; x=1798220930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
        b=2Q8DdCUiDSn1BzOA4TRCmt09l76icQFHJmjnDf2FFo8c67QTNSSRp+LKAOwmFLk8R+
         If+zwJQ4K8Puvq5F2NOXPfSaS3fk7wb3JZj+vpMICHfoUgdLd/02kqKIatmOfbjhyk0c
         lMbdECIKQVk9mwVgmXTcJGoMuMxmeB7KvSHHmTUScwEsz/IRC9dsZ70DEQinmmlng+9J
         XLG1YjS9BLyM18dOsDTfgRLZ/3v6DJc9GybQg1igCZJFne22ET8OtH7Ssy8C3woLvL6z
         O3FmzW0SmvMifYRMNxcbEEcmqA3YU//U3xRnSphEk25LE+Rf2Rq0w8ob73MdVLSsMLdc
         nSkQ==
X-Gm-Message-State: AB4q+uF77hnUcQEj0Cmsrme5qX/dKeMhie5+8jcdHdgDAxoBdrAEPzl6
	H3ptFXVNdbpelg6r0ZseqI2aHNW61tmDuBzTMGYp4hinWZN0AG5naiXv6lLPkCEgWP0=
X-Gm-Gg: AZFdTZcoXpCSy8UY2qL68oS02glMeh9s6rtpKRavLmwM6GNl6EB0xWldua2HRB0Nd7R
	dWzfynNNoQV7b+N8APziRdfwXc7vy/XJD3RSssnHB6d4WFXTgLGGqZZ+t26VAnymhU5AuRsgmc8
	a4wAJe+we/bLlPCvqP+reL2r6Z4lk5oMmCdQf80SWP7FWKIhTB2VneIh4MjyYrCwvXP8Al9dPfA
	Zd9IhC604EtHi2koNFwjvO2kGI8wh+I5YJkQgXurNiEAaLaLVKbTJZgingZTyqwJig/eqEz7K33
	qInQrPKgpDMptrqjXa6N9c/QIY5EWLQ8EY7tIbGSky3FOJ4Ii/X/Gzb2CnKjOUIFxFvF96rkORF
	cR49nHAfM+ZAsk8+Lrl279ZpYfhC3+F+6Y0sS96ic5ZF3qCmTTzjBSZBmel8jjjzf1SW64Tu14C
	BFOzA6TSmojUhNG7+m2QbgXL7OrFQIRjNDvrqSF95Fl5BskZIaUxGbqDCRZFAlA7fdG8kamryfi
	Zrm9RaWgmO6KpYlMnoVQxQUUuLtQN3xVERlU+S0BSQUtJqPy21jKaVDZm5lzqKe8TKHcbDJOwBY
	VFwURfJEdZKjbjauwPE90UxIDsdOfyyIHLme6TLd9BnLc/s=
X-Received: by 2002:a05:6a20:7d99:b0:422:f2a1:eb12 with SMTP id adf61e73a8af0-429e9fa2f78mr6704741637.69.1797616130378;
        Fri, 18 Dec 2026 09:48:50 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce414feb059sm570181a12.10.2026.12.18.09.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:50 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 09:48:40 -0800
Subject: [PATCH 1/2] MAINTAINERS: update the OMAP2+ git tree
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-omap-maintainers-v1-1-a422a3e440cc@baylibre.com>
References: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
In-Reply-To: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=791; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=M6fy+lM0nGkxG913jtMqkyQoG8fCO6TCKFvLBC+qexU=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIAFOHmBtSnNVAmMyY54WQOdSDqQCALAbXSw
 dYJZxm7QriJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZSnEEACSrcpD7NTDwSP22NiMPL7WC5NvhIf3U+0sPExBQBZcKiFIVrn97LPI/52X6zTj584Kp8O
 wKslvYv5z2FClPVoUQukNuf8uv/bJTe4+3UpqNrxk2wCtJcw09DWxugyrVrjITX8Ir6pIBTYQUG
 6OtLssE1MQOFsg/o7q3tg4Rqxl9Kad/vikE54rWyEd4NzOz3Q/LorMgMHuamlVKmvTosXnV0SMM
 SiphJoH9J7fg7/TyBNiJ5tixl0MfmstnStG/ZaOYU5SMapujASly0ubEZ8hVsQ6LcW8H5L3WZlS
 YRLa5710Gj5DciLQJAksJOwz+pJ43cqKabzRl52g3e+8J+M3rtLQnhrf2wn/FDPamzqpJQ0oghb
 vlgydYujr/uyyHwJTzo8yum2WQAMhteh5WwBzy8uo95+AZnnYmPMksWSJNcaqgupUBxuWVgnTzo
 XaP8crGqa252tzgfKF7575fSYJdBdqspGVveOqokJz5LKaQh7uGOeSZoXp7ehjwx/edSfNgiYIU
 I0kd3rKjudvevBkJaA4d+C96m/MJwFTpj6MM3e0pSejOPkXextpV+rxgjNeJ12XWfUwFB6Se1Hi
 5Lpi1NKHQy+GMv3Z3t3pig2TkpcklXJdJWUImE/pS/bGkpY44CdK5qF/uILkfDDx8+GMhrJFvSu
 f7k8M+iN79NsLew==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

OMAP2+ patches are now queued in khilman/linux-omap.git, not
tmlind/linux-omap.git.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..6e70c18357f1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20542,7 +20542,7 @@ L:	linux-omap@vger.kernel.org
 S:	Maintained
 W:	http://linux.omap.com/
 Q:	http://patchwork.kernel.org/project/linux-omap/list/
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tmlind/linux-omap.git
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git
 F:	Documentation/devicetree/bindings/arm/ti/omap.yaml
 F:	arch/arm/configs/omap2plus_defconfig
 F:	arch/arm/mach-omap2/

-- 
2.47.3

