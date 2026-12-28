Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432721;
	b=H29W0zSfOJ8VqLt4Ul45m1TlsC/g/yZto+QO6xHS/fJ8JufV94F+7ZwwK70Z2ASXJcus
	 eHQBMO/tqCPdNRkmVDVVO2PXNGs4qf/33L/w5h7RW9yMrgc0R90VcR3pk3N8HFfgdsKFX
	 aKTbdP6hF2j4QqmYO+2XcpaWiA8GDPpMXHQbBB09Vh5MWqxkqDUBWYkctkFW1iBC3AcLg
	 ieTnVJ25iM0UoY/3xT14T25GHwBqopCqmNdIZaiH5PrilN85misPa4oupbOafKS8GvzMz
	 FbRFuYbpk0miJ+4EbdsOFtPgs7qsqXy8P+LCqIyCyiUDY4kw77Nb7NMKlZX/CJ3+uYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432721;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=yN8c7blGjTytcZYOQK2nd0cO3QMKx5F1uo01dZw2i8s=;
	b=41f6YGbWLr63MzigfXQUB+hn5tmisujW/Wjq/4dXDlNp7Roh5ZZ8bBZVJ/mBvEP0ovuU
	 FQ9PWWyGAzR3kk4MhB1XkTTYkRFpUf9VCDu7sHWadpwHnIGedqg7FlsX8dRTRlibnB2j0
	 sfK+fQjuixJHztfigFgKu2E4J0SdkRcTX0QlqKeSattdo3l05BYlENfvB5BtiAK+Gs5yj
	 Q1aITnHzEkQpivi1pI4tll1iJ0PYzhFlr1aqrSSE4BPi3RZkoY8G9ngi1dXxyWCCjBQrw
	 Md6/2Rn53F0HdW6iSfRFfKp/GpxFiwYecMI8zvjpjpU+W6KxDg1jykGLjF+bhVZ01oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxUC3liI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12B4606A68D
	for <soc@lists.linux.dev>; Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxUC3liI
Received: by smtp.kernel.org (Postfix)
	id B12191F000E8; Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432721;
	b=xApQ5C+r6mg2Aeo0xkM/DBFmHLX3gCA0LJ2nNfNBxlMfOus7iO4OcYs11qK/keaKVJWV
	 u1EwHUnp/M9rM4UKJWEImYuHGppkMjpg5IwZ3v7/JaPbZ48Qesv9WHIs9gM99JCSulwdG
	 QCqwi3NGT30KTiCxlfyQNg+klRRgBrt6l1xMLzmjzg0n0mcQrfliimRP9YuMHSOuOv/fN
	 kTuFcg8f1WRze/YxI78MeX5MTCt77NOkXyTuW9/jHRpQuN5blfMD6LAmATISIneI1keR4
	 o+rUProQmzp6/IeAAZa1tNxzLnAG8BHDaP/1LrZEnrSawfd5yh/LXU4dH7k50r1x07w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yN8c7blGjTytcZYOQK2nd0cO3QMKx5F1uo01dZw2i8s=;
	b=QF4D9KF3HE3aGJnYODCU5l6OLYG0c3qRfeLx12PrP1AmDMt04TsY42yyDT4D302hliss
	 IK85oIyMak+gwcA1Yp8JZiqxwGMy5Tuc4d/MJw5BCC+uATkfWpz1dpMuaoeADbT3Q5gEo
	 9HQ2qvSdLVloZsrehekc4Hzy9qbEzRv3v6jWR4voGVmU+CvUlfEsamFywvisvs7g2YCH6
	 oIVMkBoGgo2pWKfArx2G397n3BU1ZhDwO8QBmykRU0u6oXs9IM2Dfb79yIcRTqa3lqrF8
	 sVaX0p6e9sndNemyhkxN6h25MLLMo3USF9P/0/2ZrLKrmtpZCfMIHQxMSQFbSoIA4eA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 978371F000DD;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432721;
	bh=yN8c7blGjTytcZYOQK2nd0cO3QMKx5F1uo01dZw2i8s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QxUC3liImeBChQbozNoX0R7Y/ypBzC8sTy3Ft93jl32AP18/Y00h9k84fJYrtD2A7
	 6Z1n4RSdZzadXQkHeRFntLmRp4DepfV60N5wrmiQq5sf3Fl0YAXn+iSbB7uDLWodI1
	 NepsIX0tFbwCOvX+UDE53oEusPcLTEV4+s/HGIY1zAshP505STy185S0TQ7MQWoY+r
	 tAH8JtwqmqdXTf4+mqRYKRi8ij3kYnAZ17zE8twekdfuQ1bVcGk0RkfsBu+qjS3Az3
	 Wl/aIpCPE0IZeiY+2NJfXtAhewtS9z4U+2tAvPwPYEbXtSQgA4hu12ZA1HHtjoLlqc
	 1Ij6YblsMjzcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22F1D58295;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:41 -0500
Subject: [PATCH 3/6] gpio: pxa: do not claim the registers shared with the
 pin controller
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
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-3-a63c1416be8d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=1923;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=o4xzH9TcobINbOhzVA0I+9rkLPA3LyUWPI64WDAyVZo=;
 b=cO8eRDTjfpTu+sUASlmrKepQfarDMpus+4jER9+cnl5FntExDGd3ZoSIHuToKcpVh0IklWVP7
 yiym21ozMvkAuCDMge7wx+WBT9tLpbUGmI9nTSbI70jHYO6VqG96hwM
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

When booting a PXA27x platform from Device Tree, pinctrl-pxa27x probes
first and claims the GPIO direction (GPDR) and alternate-function (GAFR)
register ranges at 0x40e0000c, 0x40e00054, and 0x40e0010c. Those
addresses fall inside the 0x40e00000..0x40e0ffff MMIO region declared
for the GPIO controller in pxa2xx.dtsi.

Because pxa_gpio_probe() maps its registers with
devm_platform_ioremap_resource(), the underlying exclusive
request_mem_region() call fails with -EBUSY, preventing the GPIO driver
from probing.

Switch to platform_get_resource() and devm_ioremap() so the GPIO driver
maps the shared register block without requesting exclusive ownership.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 drivers/gpio/gpio-pxa.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpio-pxa.c b/drivers/gpio/gpio-pxa.c
index 04c70798f..a1bd2ec19 100644
--- a/drivers/gpio/gpio-pxa.c
+++ b/drivers/gpio/gpio-pxa.c
@@ -616,6 +616,7 @@ static int pxa_gpio_probe_dt(struct platform_device *pdev,
 
 static int pxa_gpio_probe(struct platform_device *pdev)
 {
+	struct resource *res;
 	struct pxa_gpio_chip *pchip;
 	struct pxa_gpio_bank *c;
 	struct clk *clk;
@@ -656,9 +657,16 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	pchip->irq0 = irq0;
 	pchip->irq1 = irq1;
 
-	gpio_reg_base = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(gpio_reg_base))
-		return PTR_ERR(gpio_reg_base);
+	/*
+	 * The direction registers are shared with the pin controller, so the
+	 * region cannot be claimed exclusively.
+	 */
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+	gpio_reg_base = devm_ioremap(&pdev->dev, res->start, resource_size(res));
+	if (!gpio_reg_base)
+		return -ENOMEM;
 
 	clk = devm_clk_get_enabled(&pdev->dev, NULL);
 	if (IS_ERR(clk)) {

-- 
2.98.0


