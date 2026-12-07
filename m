Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674403;
	b=mdbzWUNeUd/Rgo8gYSsPtm3B65WQW+xkMjN/XYw2jLu15PwTmqQfEqDIOvzKUPJT8MRB
	 DcKwMguo8Ro+YApSfXfg7QyU8tz8+OvVoD/w1JBFk0sRIhWAZAq0z2MNTfgANJeKIksQg
	 tIMH9J2ZbGKfysYNVQA9e+pl4V5tpKyTDw6ZoMW3nfQFjQNdwvbuXF36w5gMbn4IieSdS
	 FocwxsET1YoNVWMzQ9K3QXjEZN7kfjMSRqDLiRRNKwoqIMq92ec9yeU2H+LmPDXWwwXJN
	 eZD3KbrKLnePbv+fj/qDH1wg5nSThKBvzkJ+lTJFdDtC/Hi3jCQwcp8x0a3oFGi9OoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=;
	b=DUJ5N6beaTth3zpgqpnMQ2Gi7JuTNYRoVv0fzRa/87DviJiRGocoPL/HpoJu0of25oGv
	 TOCy1kt9HVFSbgrniZKehU9T+gdO0NjDbJvrVTGINRRVgyx3C6zk7vs/lt14wnv3HPUgE
	 Tdv19huxmFRm4zGwxtSEiOQC+uD7V4t7xnNHdyP+GleT641pgFZGBRPbh9CXqncPP6/kB
	 R5AeVSmh5dsoUKDdxVrLsQlEu8tHA5q3DzCTzpEFh+nX1MO3KvpAp+7tL3lY1Wbmo+6Ef
	 AgGSY3VZ0TruyUP288Op/5c+XtJ/zl/hWlSGussjlU7MRKBqUIbA/uho8Cvu4q5tgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hvoMO1iF;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74B5606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 20:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hvoMO1iF
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0426a65e0so21927285ad.3
        for <soc@lists.linux.dev>; Mon, 07 Dec 2026 12:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674402; x=1797279202; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=;
        b=hvoMO1iFe+BmWleLy3no7gqdBK0rS5IVmYtX208EXoGtcA3SQc28zWt5AFYWnPY9XH
         YsZrG6w1AEBnKGLkGfg3xzoWoPnSz+qXl4Q8E7/vSX3wCqoFzCzAXFypsZcdbEm+4ScA
         vJwlyu65tfgk49vC0qH7tkXFg5W8lbuiKCz9HNxgmFjRUMbK6X2xk9lFgCGyTaw3UZxk
         3QtN2XGRN1gNs9AEwcORwoBdwtQVpMkmwWYyo2QiYy5zjfE84RSY7wBA57y94grMV1MV
         kVxyvjgf0+/hBFR8UiiGvCXpYLUSJOxf65UhMdN4qTKh3B9U/Xj8JRgxFVMztDJ4YEzc
         y7uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674402; x=1797279202;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=;
        b=mv7I5UBvoIdozHvIs+Esbj+AGzVUoPXPEGUAxw4Ldo2zUL15Xg8U7w7OzTcR/zH/Md
         DLQ92x8WqVRV2a79VobkIL/KFryFsHEQ7yunVzCwicbGwro7o4VVdzaJeVc9jS+TKxMy
         5ibJWG+usBw7Vu/pRphUj1YrQAumZ2blu9i8duUiBCjWTd7o9yv7sy0/IjaOARjT1m1h
         c7ZNp3AAwb9TUlGl+yJz6+PWY9NM1lKXZsDjHKwZUdUMj5bFoS89NmLX9pIsFivurjN4
         wMM5qjvRmpN3LdiBYksragPUzq8//9cYyaTJnWo2zDZBp6RP+rA6ySki9d8m/RMDQrn4
         6MBA==
X-Gm-Message-State: AB4q+uFa8NmG2kOR+QR+3644S3IShx2LCHL7T82lOqJ1qGEcQZwdc9ME
	8uOVvgXU+OlwQBW2R904cb5CdnKnYMatrdu8iSebdQfezpKGThB+jpEYL9gzB5hcnFQ9j37p3Z3
	4IOA4UU4=
X-Gm-Gg: AZFdTZelzgoavDJo6ji0lqdUn2MSAIKIH4CnJKD9n422q72WR3gTNUPOJ8w4QgmimzJ
	Om2j1AUaemnjJCLzV/Ct+3pxYNVhFu+LWgyeaOYTE5QAmtxhNpW7UE+rnfYvYF3uHHS+LgEaWNP
	WG29waN0lc6nUsmF41tKodXLyy5wXBr5LnRLO8JRa6K4B06xLDOp1h4vqlIs/jZ+dEGtzbtBPIK
	zIHKIjvE1jfGyKtITZmNyLyYonZ+CaaKUj7F2eqrg93SdKwztpL/o68ViWppRfDVNkcALP6do3F
	2ZiKvTelXtJcI7tBj0DoQ0E8uCAYdg4PRn2QiaCfuGCplkb6phPL6O/2DFUNRyL8IrboZWqsdx2
	wN1SiXIF94nw84r9ZVZIcjg+ht39okdWzspMpobCSFbmviU9tu95f8cJD1UimwOj4sx32k3bwKe
	sZUozRG8sbGlm4QxJtvsVvtV8r1Je4+XHl5uU26Z5o6RZFboWwgTQwTnPPzowP4A70RzXwYNqFz
	cUguotbopBULnq4mWRQGAqtFW+vQISMFwkwTwIHoS/fcukFjwGUNmolD//4B8kpBjJnqs8VIc0w
	4uqdBranY8vwMbWjPGR99RoQVg==
X-Received: by 2002:a17:903:3887:b0:2f0:8c3f:b59d with SMTP id d9443c01a7336-2f1ba19ef96mr101115355ad.62.1796674401153;
        Mon, 07 Dec 2026 12:13:21 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f1b791c609sm55525465ad.34.2026.12.07.12.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:20 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] soc: drivers: OMAP updates for v7.5
Date: Mon, 07 Dec 2026 12:13:20 -0800
Message-ID: <7hzeugn927.fsf@baylibre.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/drivers-signed

for you to fetch changes up to 7cceecc97fb4a16eb0a39483ef33aa09f21ab788:

  bus: ti-sysc: unregister notifier on driver register failure (2026-12-02 16:31:23 -0800)

----------------------------------------------------------------
soc: drivers: OMAP updates for v7.5
- bus: ti-sysc: AM3/OMAP3 fixes
- bus: ti-sysc: lifetime fixes

----------------------------------------------------------------
Andreas Kemnade (1):
      bus: ti-sysc: fix I2C quirk for OMAP3 variants

Can Peng (1):
      bus: ti-sysc: unregister notifier on driver register failure

Markus Schneider-Pargmann (TI) (1):
      bus: ti-sysc: Don't reserve the system timers on AM33xx

Zhu Jun (1):
      bus: ti-sysc: Put the OCP node after checking compatibility

 drivers/bus/ti-sysc.c | 38 ++++++++++++++++++++++++++------------
 1 file changed, 26 insertions(+), 12 deletions(-)
