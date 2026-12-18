Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616133;
	b=47NXVYv5gnOfe58SHB7iryJAx5F+zAtat7dNWBmj0EywO24n25EIbfhn39o75FVdfPql
	 vbIgyGuYhLASp/bkInuezWdaFTmu/aqUNJNKWpCLt5z8BcpfnfIH2gLS48mHnkmlW/ExB
	 zjhAYIT6BSol8TZaJAxwfK0Oevat49hw6i68RHgzfZZa6VMfG2nX6af1VOQiqKL1/Go1J
	 9QnM+hf8c3KIk6XDmNOBvk1Wyc/GP9fTZzov30SDEFrKf/V07T4olbOXg+2xzXcVnQ09E
	 ifJMzGVWI9WKAYuQc7h3cdZhYUxB0lHB+lgwGFXj/mbvlQPPRudXYU1MWOVDgdYM0tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=;
	b=uAIlRdyzSyUEKetykhGdspO8n7t4Vt+m/16aN7NFJuCK3Q98TDpk3LOxU3ANVIVpE/mg
	 hmD9DrGLxzaooZa9BS88kVTUMOfpZHGb1oSroyZEi/yJk5ekcIspgl4Y8k9/YoZIHBdq1
	 nZkOgFCtqvYRyJkBO4L6cbzl5x9x7EvTCniCHkyCGRGTT6zqrI9SSmF0uuAiZ3p4oa2+q
	 3lUGycrsI750rQ2CMgXIN192wGAqMkLcq+7idpTUuLrM3uwg3VCeTStsoJr9ko6fcRbrS
	 CK66RFW9CK9zTzUbvU09FRXsYitIcaDHAIyhRYIzRP5x23aq57ufSlnX9kRDuDVkjRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dCxtLZa4;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6DC606A693
	for <soc@lists.linux.dev>; Fri, 18 Dec 2026 17:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6DC606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dCxtLZa4
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so756017a91.1
        for <soc@lists.linux.dev>; Fri, 18 Dec 2026 09:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616132; x=1798220932; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=;
        b=dCxtLZa4UM8k2BwnLJ+XmtoT69Cb27JqaU98OfQKXupQ/qMj7ww3kDUxCm5BY7Y3G3
         765/k7oQx5VtvnHEphu2Qt0eM3O5Hptn4/9pP1jyWDPoIHQ8smu2O6o4srFpsY8oyKNp
         f5oJ68Fq6bmrNm+W/9/gSfVDysNfyF4rnv/zN+Qq6mfEpHmbn2dMKrslVj+j6aD9ctpr
         rVgIRhK50GLJCYqzBmWGKQp+oFsnZ7gjVLBWGXfBA5mBjqtiryAQUgLsY/px/J/jtunn
         eNU28VmydvZJUeHKrEzjgjHAH+NHKJ84amMspCDMhkiM37d107damc2af02e0+A1uTpq
         oLIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616132; x=1798220932;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=;
        b=oV0MjrMuTXQC+jtX+UoPB7yI00NZul7jTo58k0yYPnxUej45alzJ/rYMLcUMs73dr+
         ZdB0YYMd6Vcu0rv1wpwb0qsV92SfGseu9vLkcY7qQnjpwLJ1wqdJTeToFjphoHJcOuRI
         xd86/TpzJ0HqQtVm/zlJk7PFYjnFkfq58XJfQTtech31t5B6A0PLrk8NVU2Afelw0aiO
         1iYxipSKtj9uPhN4/kAbtUh04L3gtM/IaAFhx2qsbWiPr71nb+MYXv+C8hYnp6Tl82da
         i9bLQLfnzqipLXQCsJkalXpr67cN/1HKk1n6s0eL2awYLVALpJuMPalzu9uPKuvWkn4g
         Rh2w==
X-Gm-Message-State: AB4q+uHYNkFE8R/b3yn0Kwx2i94B1OLA4QtV+Ez2gUPUJhVWQH4Ha2va
	887lQz6NEQRHF+3hsTPygMgXpYJZjq0s83RDuTwXFIqt7AJ6t3dw/tJARFkitEjwhB4=
X-Gm-Gg: AZFdTZeJwgkQ+PHFCghohXdjeLhdFiI1jWppoDw/1/h1c2DUqv+1HSc+ywdANdsfs0U
	3apWgYqXundkpc8tqGKqHIt5upIF9T8c/IEjxBb+d+kZe5l94G72WbdlznFqTIHgal7PY2UEZS0
	6mnxk3Tn1qVmPesRAtkRmzuyUxYPQIOBVh9AIhGPNL35E8p9tc+BVmZRlhHmXc3E0QujKBiVGcu
	n7ie/8FQo6FPDZgEpLh+82vWv6QpDHnWsFi6PIhi3F/APF/+5V6i2rI1cgs6o1eV+A+Xm0a59us
	TPUzi1alOcWwNNxCacrVXVZapVetVnFbE3K5VpFqyub/RHB3ZL3bk0WC7gdUnhVZ1Eh58oTWS1v
	7EIjmpKhIvw2a/vcQjEGzEhN5brAI75AmTp5ubkXSqsrVxjuZNCS5cagNYR+3Rqwv2M92WGEnyN
	aDmLRpO8c4orMp+Nl1wj/P9Zoe9eJGlELA+CFxxNOsEKX/yOh7u/qc3MRcw63W5J6j1AaOTryZl
	oEaVE+QM9t2yjXSfQMkFxzE5ooMwtE67V1A3zYrmZnOxDxXT/o+OcEVpQ9tUif+qZzYh+W4RcGq
	rbeWpfDvC1Z9avgzeMFwnY8+Egy+fE8SV384GLlFPYAHjIY=
X-Received: by 2002:a17:90b:2e04:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b9a5521f59mr486050a91.14.1797616132171;
        Fri, 18 Dec 2026 09:48:52 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b98db565easm2202746a91.3.2026.12.18.09.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:51 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 09:48:41 -0800
Subject: [PATCH 2/2] MAINTAINERS: add AM33xx/AM43xx PM drivers to OMAP2+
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
Message-Id: <20261218-omap-maintainers-v1-2-a422a3e440cc@baylibre.com>
References: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
In-Reply-To: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=rgjdxDY/Gv5V/wIDrA6od/oMcRS96KUXOo/6so9t3nk=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIA6u1Akgr3EGBM7CRVhIj1wZBQNpkOoxVso
 OPZP+fMzbaJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZTVNEACPey36advfVtsHFChipn1jIk5kLGkIaINzLcU4gMjb9R+dWW7qA/Euyka+AFIBZ6OC6JM
 yAAm1CJ0RRhe4lOiTKf5shaO9WqFZscziP6p3iC6L9gTLRy8OKxwDM4cWJaQAC4RmXDUE/5uIzJ
 uijHshL5ONFcWbywd9RMY4/czJPIccQRt8MNaqT3x88R5IMSLht7O3AqZoV2WPcIWRIVKwkWTM4
 +ssC/7EyV3mOay0Uph/gI8kBIEyV/Bv+MUKuLFi3tmOoyvOetetUcrbKmf2xjtlOTr/toLcxpX5
 u6Z3M7tpXtLfqid97vzkPPMSriOVA1qcntgkAsFmUK8JJwBB495xZgKXOQdEcqOp5imwzcQOm9E
 h0F9myFEwqa67YNMopwZcX6kEbet50FbqulE7EPWmzJZmSO8+OINlQm0Io1xDp82cE3Q7XCOS59
 G79ErIbekZPX8Y3i1pIVKLdO8EC1muuNaNFOwEn+SfNpK44ST4lpAAeQXj7xnv18i4V7gDSqVEP
 XIhYQttl2dkrAcowFCcq9G0WdtjtvjicaQDU8C9BYcn9yTFBuZeQ7kqc9BehWacI/pfDzYDhFMq
 ARkF3VlF/whGuH1zvAUcYCYjzcE7lHpr4jjAZpXGZ1Q5IUeCanf9MgHJLCVmcLBpfOQF4xJ0/DO
 M1P5+ViuQfA3ipw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

pm33xx and wkup_m3_ipc implement suspend for AM335x and AM437x, but only
the drivers/soc/ti/* wildcard covers them, so get_maintainer.pl lists
neither linux-omap nor the OMAP maintainers for them.  Add them and their
headers to OMAP2+ SUPPORT, as agreed with Nishanth.

Link: https://lore.kernel.org/r/20261217204730.iw4clkc47tqdfdox@unsent
Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 MAINTAINERS | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e70c18357f1..70c5e46b0f9d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20570,8 +20570,12 @@ F:	drivers/regulator/tps65219-regulator.c
 F:	drivers/regulator/tps65910-regulator.c
 F:	drivers/regulator/twl-regulator.c
 F:	drivers/regulator/twl6030-regulator.c
+F:	drivers/soc/ti/pm33xx.c
+F:	drivers/soc/ti/wkup_m3_ipc.c
 F:	include/linux/platform_data/i2c-omap.h
+F:	include/linux/platform_data/pm33xx.h
 F:	include/linux/platform_data/ti-sysc.h
+F:	include/linux/wkup_m3_ipc.h
 
 OMFS FILESYSTEM
 M:	Bob Copeland <me@bobcopeland.com>

-- 
2.47.3

