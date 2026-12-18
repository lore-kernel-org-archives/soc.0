Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616131;
	b=Vj9OKuqJY7hb2dH6V3DE0i6pXGv7Dav8k86fwyQLEwAcUEI5q2WspW7rdkFxC3vGrodH
	 btQf+Yn8kFwRmF5Qq+8OI3tyJma6c2030h/XtnYSUNafWyKAgoJ6bbkwAYhnsSwGkSvkf
	 0PZoYtckWQukqxj02pUL/xJqqYb4ZqTAfE0/KXkajcPS2rnJk26hYMmAkVtTgxVQacoZd
	 yLMQtEF/WcspXAAbFowutFHlbnSWFA16pxAk/uzCECYVc2expSyb9yM1ebTFdYJNwKmOo
	 MymYa9bUbDH5cmZkOJdXxjYci6KJqwvxEG5VSacnxVS1ri7hp0hPaHe7CCLVZZ5ohfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=;
	b=PZ6K+N04w++9Gdr2QTQBJxxboK7hW67d+wLuw+bIzAfVXP3WCYqPg7b7oe2YJTMwGCgP
	 or4WxTZkMax1WNVg+gp1DA2sFydMDUQNA59aI7QP6TPjdGmpLcoZ7ftMkWQkTkEw3m58P
	 4jGlVlKbSwBDLUWWBi7KfO6Gp2ktEILN4oG8GXA+sRvT8wWJiV1iOoLDNqLx2DMEzZbfr
	 aQMUnNfRQ12aAFwFFZAVac08c6/1Rsa62whOucLmsHW8JsVxU/PHDno0YhTXS3rBQX2vi
	 Kf/D5qL6rWNJNP/Kn142huphSXNZm1WTxfN94+BL6fKd435PtQJvp5s8qUorxamfbzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="kK/k+3OB";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CCE606A334
	for <soc@lists.linux.dev>; Fri, 18 Dec 2026 17:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CCE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kK/k+3OB
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so970330b3a.2
        for <soc@lists.linux.dev>; Fri, 18 Dec 2026 09:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616130; x=1798220930; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=;
        b=kK/k+3OBcCyUoXp/mfbNfCT/Nb7k5yJHx5L6XE7vNR7Nh+wetIyEh1WJyvmlFlH04K
         /ZzBshXtEsWoqnoH7NGhZWiCqCsH4wLg5XmhIC+gMvEBtN1miNQkWkzTrA1xk89V7yEI
         a5nPufVh4ZGMkBYq4A6nyrp5NMINNwM8wztrWnruG5O5glrMQiprZlrAcOAg47zxiaLU
         7ZCc4WbSTK7xJCJ3m1I9nX42JgBBAM+qCI/CB3R/a7LHCRDgKpxIcgZZZd3O29l8KXuH
         1zzMVbB9AMNrXd2Qs2JVSXphf2KWOK7LMCUArksUgoAK5v6Yv07r4NViBT0ckLGT9BHN
         at3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616130; x=1798220930;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=;
        b=VQ8cgXA2tWj00sxY+AG38YA5BI19deUrO7cEV1pA4y5l7YkqjhNXXcB7LmbM+nyWUq
         717tdeIPwMt3Yc9UAsT+YYWfRHacdumlGqMSynUH0zxQuiMUQPBUaqTRF+/KFTKT2Dv/
         ceM2Vh+SjG/403TBbVUtYXTsRb3T3rOvvncj3afxlpXaNssjjPw/mbemcrgRAq5MisNk
         UNFfvpfp7RRE4xWYZ7cBUG9dMaSWfrYPEK1Vwx6LcNKfEsJlO2ff+pHyS04LcFOEqfgE
         P3tUAX8cQ4BbM/60V4oYaDbGV9QnBWomEH+K8ywRyeTNAmuUphVwiDJxvZ8V3eyYW+4A
         VaSQ==
X-Gm-Message-State: AB4q+uFjqUHTTyKu9GFOf3ESsraAAM593xWTINwcR5b8fJiZNGqt95An
	wNhqDnSGstUv/c+yyIa8e76p9b5gLTHLCZL+u/AHS77Ite5I5zjzd498qDP2JR4m2xY=
X-Gm-Gg: AZFdTZeb8G8U/SHE3evm5XTmU0FXjbWeNbx0o3KkADb4ZiubiOm/7cxUNWMX99ysuJi
	g6L0Gu38JFdh+OlU2qE6geyzlbJjlvGd+QEPDPO2BuDgcNYJ0GndE+t6Pi9Ec+EG+IrRvHSTmK4
	JCt7UD7brSyVT+l7LXhHvfBlvboXNMzfRn4SNp+w1B71iOM63+ktA7P/Cb0a6tUhqK8mrmQGRUG
	rkPv7zsa9H3G4aP4032kZWfUFO6GYUX1gXteXwjZIUPwxnugnFMNICoT6vLNcz+zk9ggsmnFp0k
	+6KYbSrMCPaSmLww1YRy/c6WRaK6zQrn2BgjN0U2KDApgV8dscNQE9ML4GwshrENMZPEP14qziW
	0pHkpfDcOUcBDk/bnTLVvvS+kiA1YVjLgu5bF/rPdjD7UB7CvBpECW3TKrEor28BX6Y/sYRiXCs
	7fSPQumUPF39iBIAPuIznhfgx6Nn12g44riIIN3zkaRLOdrKAYoDOx4j77oRdufwRQd5wXZUH1p
	ModIL71e1ri7oOiw2z1xrVShJ+Yu1J3BwmeFEWj+LMlqsar91OSejS63hmtxTGfvCKQbzB2RXSO
	IaoKtBu6oQlyNVpNO/LSfYhBLk1yspEbPQBO9c5PXTOU5Zdo
X-Received: by 2002:a05:6a00:b8f:b0:8e2:89a4:d2f1 with SMTP id d2e1a72fcca58-8f22c5a86b5mr2317688b3a.60.1797616129543;
        Fri, 18 Dec 2026 09:48:49 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef7a1b61f2sm11527735b3a.40.2026.12.18.09.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:49 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Subject: [PATCH 0/2] MAINTAINERS: OMAP2+ tree and AM33xx/AM43xx PM drivers
Date: Fri, 18 Dec 2026 09:48:39 -0800
Message-Id: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAPdxJWsC/y2NwQ7CIBBEf6XZs2sKNpb0V0wPgIuuCVCBNk2a/
 rtoPczhJTNvNsiUmDIMzQaJFs4cQwVxasA+dXgQ8r0yyFZehRQKo9cTes2h1FDKqFzbXzpyymg
 HdTYlcrz+lLfx4DybF9ny9fwbid5z/SpHDYzOhDZ6z2Volv7cYbICxn3/AEpzv8KgAAAA
X-Change-ID: 20261218-omap-maintainers-8f0734ef8baf
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=769; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=vI/jrNse1NLL3CNFL87XSxq8SZS/JgoiOTUX94OfxMM=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIAQ1c0nTIqaQEb0H3PB0nvFZiwWhVEXUisJ
 xIJu3hORW+JAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZZ5FD/9ePWDFWCttRFZms3DxYn68Z3F4pVETZkd97ndrLClyFJvxFaVKu+IHK7EZfC7pLlwtyiH
 pIkU5Q/qyVKYjhJyCZRZu0KBPKQQBVYFxFGLlCn+phv4IjhbLV9ISvkN4mbqF5Ynazo8q6GKbkP
 wDwFDppE3M4vzHlfDCaa1+pT1yWw8fG2MggIJlqfXcV3kla+IsuR+MsbVr3g6c0f8BPTbYBBC9Z
 QbjuwCWJRoG8CukAMh8nWQ68MNwND3aRGEB7nhq/X3ePVZuP2nFHSjmqC+iidl5Hy9CkHVl9MjL
 24iYYUTW5lILJJrzRvBp2wVvKp7k0vYfHHxpZBrO8EyWEYuwMKV9ZkX09yEcUJ2RbiivCz+xs48
 JjF2KrWdsDRBqCCV07OBXeSLTtU0SKiOVO1DmmZCJ53g1R/YoUNA4N0y9tfhNRTXjDiLh3gV1Wm
 Em1f/qLSCqz7JDGkE458Na0Jb1oUIk/G5Nj+oE195Cvviz2onnFjhzVkq+lSx5l0BhqWKBZBqSv
 3hlDRzxqUmRYHxyE/Q+VwqlhyQ6KV+NzVYXglClIAa75xjo7Qw2o6rsq0do9AO1nOx+B0rPJLzQ
 B8mDQSDlK1rMMqpmtUmdDe887qLscgUb1bUn5TzPF2+0CiXmZ0z98uQIsB+gKSN3+B4hJ8YkwzG
 s/43yr9oi4q3jMw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

Two updates to the OMAP2+ SUPPORT entry: point it at the tree where
OMAP2+ patches are now queued since I took over from Tony, and add the
AM335x/AM437x suspend drivers under drivers/soc/ti (pm33xx,
wkup_m3_ipc), which until now only the drivers/soc/ti/* wildcard
covered.  Nishanth agreed to the second one:
https://lore.kernel.org/r/20261217204730.iw4clkc47tqdfdox@unsent

---
Kevin Hilman (TI) (2):
      MAINTAINERS: update the OMAP2+ git tree
      MAINTAINERS: add AM33xx/AM43xx PM drivers to OMAP2+

 MAINTAINERS | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)
---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20261218-omap-maintainers-8f0734ef8baf

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>

