Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131385;
	b=StQfbtMoqQWpDqr2veg47GP0GVqFiHlt4qhTkrwzV1JmNkiXysVDGRENCikIRxO1Cg5q
	 JrLwCOWICmgEkstzThuJMsAzgv3UELyzHJ3xWp0cJy5OAIKG6s3ugbNytsSx7CKmVFkzy
	 OTgYhezq2rHG18EXF8TjEXLOKOwXGx3rQB8b/Q4/lGiomxPjNC0ubsNTt+FpoQTM7BLfQ
	 0M8Cy2AGYhrIrAd/xrefVbJqWvuh3LDTMVXZC3RAYmPErBXT3PM7X9YlSWZe1ubhMzPea
	 CiGzAThdZHLaAzOq6zBzwC022d3ntZLcWw+g8DqAvXt8gszujH8hYAgxFV9XgNAnRgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131385;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=g2fw+3wmNUUXeadil8qQ0GAB/Xa9tkUhsJN/Nx7oIyc=;
	b=wdQA83jmMN+fIWsI7VOvSbxqNvu5uCrqxlQJsi60JQ5ns/UrBXkkApf3P4aOS70Er1dj
	 r83O8H/wPlpV8P0dZRm4G8IbUrqBXf8N7fO773LKQVOet/LI2e+Ikyo2CbNddzRvp5HhY
	 XpISe0nM8A9LWeKiq1WpkYFrw6zvsTm9HxBBLEI7dWlG75eaW6+ZgvRLXTkI3j3cNShYX
	 rl7JlC1V8P8bpT2pybdUG4KIqN4GCmGAu8VpQYIVIpeer0J/HK/Hu5j4BvYFbXKvEFDNi
	 /V+jcBNBpvZZ9Bc1R0NMy8iqa2DGwHFP/ddSeRw2NLVJIcrzx1d7zyydkKGTSnIiQPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A76L3Wsc;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B18606A32A
	for <soc@lists.linux.dev>; Tue,  1 Dec 2026 13:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B18606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A76L3Wsc
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56afd82bc;
	Tue, 1 Dec 2026 21:22:58 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vireshk@kernel.org,
	linusw@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	soc@lists.linux.dev,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: spear: plgpio: Unprepare the clock on probe failure
Date: Tue,  1 Dec 2026 21:22:43 +0800
Message-Id: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa231c5d52e03a2kunm1e48029248613e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHh5PVkxIQ0kdQx8aTU8fHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=A76L3WscXPaB/m/hj/Rjd+jLzymumpVKW6ydSPoIGhwysUEeVAZWWMSb8vNJp11bcf/9m7sdOqSWZChx/CzvNuCKPHLdlf0I9uQiZiQx+n54mbgOwYx+GhR+HhRazfMnmgxj/9lx2L1GMf5Hm83iCMK5/Ynftpo+L0Y+BaLedeM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=g2fw+3wmNUUXeadil8qQ0GAB/Xa9tkUhsJN/Nx7oIyc=;
	h=date:mime-version:subject:message-id:from;

plgpio_probe() prepares the clock before allocating the parent IRQ
array. If the allocation fails, probe returns -ENOMEM without undoing
a successful clk_prepare().

Set ret to -ENOMEM and use the existing unprepare_clk path so that
the clock preparation is balanced and the allocation error is
returned.

Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpiochip")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
An AI coding assistant helped trace the probe error path and draft the
cleanup and commit message.

 drivers/pinctrl/spear/pinctrl-plgpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear/pinctrl-plgpio.c
index b5fc76e..fa33fec 100644
--- a/drivers/pinctrl/spear/pinctrl-plgpio.c
+++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
@@ -602,8 +602,10 @@ static int plgpio_probe(struct platform_device *pdev)
 		girq->parent_handler = plgpio_irq_handler;
 		girq->num_parents = 1;
 		girq->parents = devm_kzalloc_objs(&pdev->dev, *girq->parents, 1);
-		if (!girq->parents)
-			return -ENOMEM;
+		if (!girq->parents) {
+			ret = -ENOMEM;
+			goto unprepare_clk;
+		}
 		girq->parents[0] = irq;
 		girq->default_type = IRQ_TYPE_NONE;
 		girq->handler = handle_simple_irq;

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
