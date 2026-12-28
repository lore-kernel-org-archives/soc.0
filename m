Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432721;
	b=gbce+wepf6RodwFoBidDR/Cg/fk1tZWTlJspvXc0p5M7YGgbbPFEkleFNFGl7LRzR38w
	 VfZQnhiejLYg3PZjj2LZrqZexx8EkEkc0tNaAn/tXsPeks6MGiBBRSlFzVTdc04eHvlKi
	 Ru4Yv1RbAH9pzPVfbC9hhE1+6WthIlNhQ6ct2eHYFbyTvXwdPr8Nu1DqN2wREYbigxQ5r
	 lhlBugFqca3E6bJ4RD06Di8wTU4CD3OcutnI5odQsAckz0hDYSv+fMezGV1a2bw06UoIE
	 GIebBBIKV227VHinNmWzmFC4S2Lxeifg5kHicj9N7RIWADWIJ1/Vn0AF9IbvyuVWzMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432721;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=TgE1fZI+yg42aWs50qH+pfO6GWzNhwz++sUsrHOMBD4=;
	b=z4QOSh71ZcThyuDrZSXYiutxJoSHP2zA62TyKyRvGBOEvAja3Wnbb1AAjuyx71jbh6Pz
	 mAw58AOyKQavoAElRnIi5aKn+N22+ZHZzRkY3gr9vI+im++cSri3p4mMDItOQuLaRL89K
	 x7z6XsZFIlQxgI+l3VlvXbx8SQnGXtbGjg1+3Phn6yMj3bhqkq+EYu5dCY7LUnZ/QxRrW
	 /+bl6YGHI6ebC4DOKyp1X6hwMYzcx1Mzndpa4LDXzC0bvSJBHPGmLeYBpsZE2c2f9Ohan
	 BiM6PXWpCF5+IHQu2tgpgwuL6PZ5R2ytAy7OWmIAXD301L27sYQuJSVe1I33xgau87A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2eHzG9W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE464606A6A3
	for <soc@lists.linux.dev>; Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2eHzG9W
Received: by smtp.kernel.org (Postfix)
	id CDC6C1F00AC4; Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432721;
	b=nteQNslu4h/UwTprEtAxIS4Pbji/vIBjg9WckSMn5Jl1X92xQiMqgO2WIIAgpK11yy3c
	 voO/jWVgsVN4lgDKFVlNv/AIy4QZ5kqcZzNfwKscq6PZekU1jGvDKWkN414vG/jr7jRrk
	 xiFIz2YNpJs4guCftqjgAtfV3JS28+r9BruLfhAHEWvsEdxvAMyy8UCARG47wwpagmAGA
	 YxFI/U2VVsd0IumDATfRpSTSv41h/+tZSSAvtHS24gaI94BK/afl9jQ0IQF/RZV02pzqO
	 dPBLyhpZFsHamtR9LstNeckHz6S9fQczDtaRiqyu66Sk2Hv1xOYZWo35U+T8Yph1dnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TgE1fZI+yg42aWs50qH+pfO6GWzNhwz++sUsrHOMBD4=;
	b=DONPG6+kjh0wnYKxKFcRy6XyM79IYNz78WXNPvYfF6NalKvN8DaNnncXgaRQyW1PFGnG
	 I25hAkjfdO5xZArR5yLnfjWmSCR9wbDBD1oUk4JlVfXzLsuCPRsyDr8ob2ADz8tTKRBjY
	 Vva4XprlRfCR8CcqBA6r19nOJ/SfQCc3rHVuuq2enKsCVbOzDF2jZepHChVi3JSYAEcGO
	 LjPfgNfVXswjEOz1J1QdPOK6DmCGjOKggz+KGQkCRUyn/W979eEesEy0xmPgLlnpR11l5
	 Pihj8Tlcfn+zTxWIm9m5NhvCVWiivULf/7Lbmrxa1/OJPsWi4YMjGsngd3yutFumdAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D82001F000DB;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432721;
	bh=TgE1fZI+yg42aWs50qH+pfO6GWzNhwz++sUsrHOMBD4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z2eHzG9Wiu24GD9xuymju3q42GVhHyCkEHw1Tts50zUC+fcX45euPN2lkQ/sRLb2x
	 WgzgruZCzByrMoCcVl/gQqFUx6o55wR6DBB1BqJsSmp+k9bJ+GWCVKpa2FPa1cqAP5
	 D7LwLV4iaWO5+NedxuN0E8fyoUZpCb1BNZ0w1jweliNvu+tzP2rq/EYtbsTNNt6neh
	 UbyL/5q56AHciR0B25Pp7G5d3vdthPgIhh04KIu+xv4mq4+rwy0fH0Ltb5ynxhZmqG
	 j7v00IKbVf3DEsQtKWIwT53fhvnF8UJvwsFe5slak7SbPD+vZbOGhDOfnOqeXXj2jm
	 RtOetEvAriNBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6460D58299;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:42 -0500
Subject: [PATCH 4/6] pinctrl: pxa27x: make the LCD and I2S clock output
 functions selectable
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
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-4-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
To: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Arnd Bergmann <arnd@kernel.org>, soc@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=4429;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=dM0QdPFSEIGNjT3UHqMk14kSn8iAusO2SY8FEYFnHX0=;
 b=S5Fn2gntIBXD39/4SEecl5trLTRzHfdJjgDoNRyBiLMWp7h8dRv7gbGHAhFycGNsA7I2idlZK
 X2VVWfcw6FkBN9PKzL/RhMTtQ1gcK9/z/+Dlu3Ecmn6aILrsyjtiPCt
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

On PXA27x, the 16 LCD data lines (LDD<0..15> on pins 58..73) and
I2S_BITCLK (pin 28) each have both an input entry (dir = 0) and an
output entry (dir = 1) in pxa27x_pins[], and both entries currently
share the exact same function name.

Because pxa_desc_by_func_group() in pinctrl-pxa2xx.c scans the pin's
function list in order and returns the first name match, it always
selects the earlier input entry. As a result, a Device Tree pinctrl
state can never configure LDD<0..15> or I2S_BITCLK as outputs, leaving
the pins stuck as inputs.

Rename the output variants to I2S_BITCLK_OUT and LDD<0..15>_OUT so
Device Tree boards can select them explicitly. No in-tree Device Tree
currently references these PXA27x pin functions, so this does not break
any existing board.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 drivers/pinctrl/pxa/pinctrl-pxa27x.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/pinctrl/pxa/pinctrl-pxa27x.c b/drivers/pinctrl/pxa/pinctrl-pxa27x.c
index b3acbaf8c..7f00cda31 100644
--- a/drivers/pinctrl/pxa/pinctrl-pxa27x.c
+++ b/drivers/pinctrl/pxa/pinctrl-pxa27x.c
@@ -105,7 +105,7 @@ static const struct pxa_desc_pin pxa27x_pins[] = {
 		     PXA_FUNCTION(0, 1, "AC97_BITCLK"),
 		     PXA_FUNCTION(0, 2, "I2S_BITCLK"),
 		     PXA_FUNCTION(0, 3, "SSPSFRM"),
-		     PXA_FUNCTION(1, 1, "I2S_BITCLK"),
+		     PXA_FUNCTION(1, 1, "I2S_BITCLK_OUT"),
 		     PXA_FUNCTION(1, 3, "SSPSFRM")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(29),
 		     PXA_FUNCTION(0, 1, "AC97_SDATA_IN_0"),
@@ -252,52 +252,52 @@ static const struct pxa_desc_pin pxa27x_pins[] = {
 		     PXA_FUNCTION(1, 3, "SSPTXD")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(58),
 		     PXA_FUNCTION(0, 2, "LDD<0>"),
-		     PXA_FUNCTION(1, 2, "LDD<0>")),
+		     PXA_FUNCTION(1, 2, "LDD<0>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(59),
 		     PXA_FUNCTION(0, 2, "LDD<1>"),
-		     PXA_FUNCTION(1, 2, "LDD<1>")),
+		     PXA_FUNCTION(1, 2, "LDD<1>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(60),
 		     PXA_FUNCTION(0, 2, "LDD<2>"),
-		     PXA_FUNCTION(1, 2, "LDD<2>")),
+		     PXA_FUNCTION(1, 2, "LDD<2>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(61),
 		     PXA_FUNCTION(0, 2, "LDD<3>"),
-		     PXA_FUNCTION(1, 2, "LDD<3>")),
+		     PXA_FUNCTION(1, 2, "LDD<3>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(62),
 		     PXA_FUNCTION(0, 2, "LDD<4>"),
-		     PXA_FUNCTION(1, 2, "LDD<4>")),
+		     PXA_FUNCTION(1, 2, "LDD<4>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(63),
 		     PXA_FUNCTION(0, 2, "LDD<5>"),
-		     PXA_FUNCTION(1, 2, "LDD<5>")),
+		     PXA_FUNCTION(1, 2, "LDD<5>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(64),
 		     PXA_FUNCTION(0, 2, "LDD<6>"),
-		     PXA_FUNCTION(1, 2, "LDD<6>")),
+		     PXA_FUNCTION(1, 2, "LDD<6>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(65),
 		     PXA_FUNCTION(0, 2, "LDD<7>"),
-		     PXA_FUNCTION(1, 2, "LDD<7>")),
+		     PXA_FUNCTION(1, 2, "LDD<7>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(66),
 		     PXA_FUNCTION(0, 2, "LDD<8>"),
-		     PXA_FUNCTION(1, 2, "LDD<8>")),
+		     PXA_FUNCTION(1, 2, "LDD<8>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(67),
 		     PXA_FUNCTION(0, 2, "LDD<9>"),
-		     PXA_FUNCTION(1, 2, "LDD<9>")),
+		     PXA_FUNCTION(1, 2, "LDD<9>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(68),
 		     PXA_FUNCTION(0, 2, "LDD<10>"),
-		     PXA_FUNCTION(1, 2, "LDD<10>")),
+		     PXA_FUNCTION(1, 2, "LDD<10>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(69),
 		     PXA_FUNCTION(0, 2, "LDD<11>"),
-		     PXA_FUNCTION(1, 2, "LDD<11>")),
+		     PXA_FUNCTION(1, 2, "LDD<11>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(70),
 		     PXA_FUNCTION(0, 2, "LDD<12>"),
-		     PXA_FUNCTION(1, 2, "LDD<12>")),
+		     PXA_FUNCTION(1, 2, "LDD<12>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(71),
 		     PXA_FUNCTION(0, 2, "LDD<13>"),
-		     PXA_FUNCTION(1, 2, "LDD<13>")),
+		     PXA_FUNCTION(1, 2, "LDD<13>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(72),
 		     PXA_FUNCTION(0, 2, "LDD<14>"),
-		     PXA_FUNCTION(1, 2, "LDD<14>")),
+		     PXA_FUNCTION(1, 2, "LDD<14>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(73),
 		     PXA_FUNCTION(0, 2, "LDD<15>"),
-		     PXA_FUNCTION(1, 2, "LDD<15>")),
+		     PXA_FUNCTION(1, 2, "LDD<15>_OUT")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(74),
 		     PXA_FUNCTION(1, 2, "L_FCLK_RD")),
 	PXA_GPIO_PIN(PXA_PINCTRL_PIN(75),

-- 
2.98.0


