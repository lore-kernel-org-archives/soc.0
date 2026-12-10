Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946634;
	b=eOqruCUWFJC1rZKYxnyWyTTVPV0NDfMHDJLJFmNG06aeTHQadMPaBuokqaZN1G2aqzeb
	 LtAASMfxPz+u2T5NigOnWHRD20P8KRzeUdYDuZcovD0SNyEd5paGc/KBpYCA//ictYz3r
	 JvYtfwCoTQdVxBRnN++MuJUyQ43BHxDf6A7qfzc0De3GqMDJVgcW8DOe2OyHDmAeO5GQ2
	 nQYzycToBH/LH+DCbGOqjkXQ6rUjZPpzoZ/iwaBnk8GJBs7DmxW1UyarYsr51dmLU/n9t
	 SU1Wt95fsb/TLSTi2x/Z25B7TlEKVecVIuUgZma8fG5Bx/MGBb3OV5Uo3JmvWlZ0zUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946634;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:DKIM-Signature:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=wan9HGmORYrv6WgdDbm5fa0mZjwaLpKbkj3etWBpeyQ=;
	b=FYAyoC1/yvbIB05gcliSXHz5sJpbmcReF4VPhRpnPmTqorhqAhcAc/7yRpvokYkzMtoI
	 DZnVcnrk8YLNJugRnmj6zdKaQzqADOz+vpAvAdwkkPro3uzRMkFekXZ3V2U0ijs0Sdk87
	 0jtukjcpqimsJAIoP8WwGTjS/m9PkkZqeY3B0CGH7b2xa734cZdIDDSngWQvYt3hLC9MM
	 OVBbY3rPqCg1zsZ36UisXlSqAmIgLOEjrSOh8uUbT8dedQWZybx4/63Tfzu0xFY5lkroQ
	 ezCkNGArkwUIJvKxBTd901JSu4NWmqXSauZ7p+06a09tdW/ktikPGEOGacVnJqHmc8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="FETnrkg/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D836D606A31D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FETnrkg/
Received: by smtp.kernel.org (Postfix)
	id 844CD1F00A06; Thu, 10 Dec 2026 23:50:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946634;
	b=Gc/XFgSVWB64Nta+jaLL/LlpyshLv+f1IOo1ad29TYeINpWrFyVRu9KYjgniasX0wA0J
	 sKVmOvo2hXOGnsCuFmg08F+orKUv4m+PgGSy4XfFgimTS4kLe0HITLJXTGkCJRWG5VtvK
	 fIPtX4oPqXYzOyGF3ctMT5W05VyBVGzZp8A7g8JbnL+UXSVRMqx5HSZ56XA8+ZYdHzx9p
	 Uojzm9Da6OIBNv/rHN2qH8Q4IwDGZICuo/9ZcQYus5UVoUV5QS4oADUU+xFA/l6nHEDkH
	 phe1vrX7Rfsh34qr920w2znwc76Yj07iZEGdvC3nnhKwIKv7PNjazkDpb4vtBjTvy8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946634;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=wan9HGmORYrv6WgdDbm5fa0mZjwaLpKbkj3etWBpeyQ=;
	b=YNMXLUZzopvkLgfiUn1x9mHSi0SAQcdRYfsILcMNjZIwEZ129oE5Wae3dHyYa9UU3E1r
	 1J6qVsggFX2wSTkwZsEiPtrGiEPu4MKXlSrkNnTltnlkX3zj1Vujw7UGthp3v9ksqrdPu
	 BYp5JC6xVDwmuvoc1wd1e123fRrfHv3PiI7djHgid3Fh4d3nSBo6xZoQmGd/2AX83/X0Q
	 6KK1qnXVFdihcxFIkNhgTw7ChDjXLeIifbpsM4CxN9SVRHZtw8f5GpD2Tel5/tyIj5iSe
	 Zw4W/G2l5fsORv7cz0AkbF9wnv5hOC3LUHvFi+/ypdpT0477oqVA5AlaHaRtQiJq6ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="FETnrkg/";
	dmarc=fail header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFBF21F00936
	for <soc@kernel.org>; Thu, 10 Dec 2026 23:50:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FETnrkg/
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org BFBF21F00936
Authentication-Results: smtp.kernel.org; dmarc=fail (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f05b465cd1so475415ad.3
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946633; x=1797551433;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wan9HGmORYrv6WgdDbm5fa0mZjwaLpKbkj3etWBpeyQ=;
        b=F2CxJ6z3HOUrneKLQTXW4yREzsWlt4MM7PG64fOdmHWVNNCX+64gkkkylUX1voOecK
         t70H1XHwWyTqJVy9nxV8tVqu+5E1BQ/gDRt7V1805IguoXW1UZHCNL/ZNTlMS8nhXUD1
         hc7xdmfwHPrLNE9lzwOtsH3YxuTsd3eFsz0qo6RRbvpg8xdgRfNJupPQUfB5xVUAD5HT
         zD8WgNF0B80xqz2WQYSIxVoz1aB8uvMjLVfgyZJ3ATxCiAqcB1w4P7fpQqwNwmnvPEhE
         U1Sa8tYZh+jugukmDJZ62ClCzse1yNnilUm9nn8MnYSNPXDXbvjYGfLu5ofwKrHlvv9r
         94yg==
X-Gm-Message-State: AB4q+uEWsmezcdOhKm++IQnETEugSuhQG1Me+ZPgdq08ALRUFmfBzIx7
	SwDYneFwrUbTTSSKiaG22yKl05arbKW0f68Y34SJlEDB2oZJP4d97e7CQuQVNxMYPBoVay+pIjl
	R33sZJ3oQZ4d0MD1G2jKc75bkLMJ/2N6c0wx5KBuUMsU/sabEsi3VRwyiuiDxxEYoEqRa4sX5lg
	61V84f9KrH2cA8rlOwbCI/p0tJZU3S/tzAHcExDZ6jb/JTEHujjtGIsqle7dKapoMHf+HsRjGYS
	TjLkg==
X-Gm-Gg: AZFdTZf4qSEAEZ2/2Q3zIjjAx6LOL+mVfhI/akUMnXe/RcNwrHv5Nwdv9SWxIcjQfoL
	WRwEhAhjpPVkUQO/LYW2tnXEj/7peT5cL4gljuliM9MjGQalcG9/v3/HasAWDVZvfquCW4LQjH+
	Dr/T75nGxEkGkejKbr/5XF/7XaULNKWfmnca4hsVYW7eQ3GX9QfcDDbyH/l+Ca10GiiGvUoVAzz
	4dSLr/Rgb60rNiLw+YggtvB4QrgvnHnl0F+DucHtImfzYtryVfZEKMYF+/CiInCUV81mpGdbHxu
	v9/YaaPNdl0FxH8e6z3l4TNzwoJ1HvxAAStl86ksqoGfN4VAJwS5z1wBB07C60iEfsUVdn+vgdn
	VotLG8O/nSBSJ8GK4ymufbkwG0Tuh/8Wlhg+CI9Bvej2FNsvy4K61kjIfPCyc+jv1PZRKSpF9e8
	0XfKwtKI14ABkgTiCvwe0OVYJXzz4YxSKQDzlkr4Gh
X-Received: by 2002:a17:90b:4d05:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b8ba8527fdmr486407a91.41.1796946633071;
        Thu, 10 Dec 2026 15:50:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b930439fsm265217a91.2.2026.12.10.15.50.32
        for <soc@kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d414ff1e9so810411cf.3
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946632; x=1797551432; darn=kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wan9HGmORYrv6WgdDbm5fa0mZjwaLpKbkj3etWBpeyQ=;
        b=FETnrkg/+Br/3rfhBRhLVnWLMQ1AWnKZNkby0jcMpNHjwoeR3WJ1iQu6rFRd6WqpEF
         8cH4OsdKCTwYNB6WGqQ8u4rswNo/RhaVoV3TSjv2yQ1tCWxxYvbQJs/GaPegh+Z8ZitV
         9xhWcfEc3Bxwbge+QRpKkoDACpYdSf7YQw9Mg=
X-Received: by 2002:a05:622a:4c7:b0:55d:2c25:9c79 with SMTP id d75a77b69052e-55e991d6e3bmr22758451cf.50.1796946632020;
        Thu, 10 Dec 2026 15:50:32 -0800 (PST)
X-Received: by 2002:a05:622a:4c7:b0:55d:2c25:9c79 with SMTP id d75a77b69052e-55e991d6e3bmr22757971cf.50.1796946631342;
        Thu, 10 Dec 2026 15:50:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Artem Novak <artem122novak@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 1/5] Broadcom defconfig changes for 7.5
Date: Thu, 10 Dec 2026 15:50:16 -0800
Message-ID: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/defconfig

for you to fetch changes up to a290da619053b61cd590b2d73ba6effc36b0e9b7:

  ARM: bcm2835: make RPCSEC_GSS_KRB5 modular (2026-12-01 20:58:28 -0800)

----------------------------------------------------------------
This pull request contains Broadcom ARM-based SoC defconfig changes for
7.5, please pull the following:

- Artem makes RPCSEC_GSS_KRB5 modular in the bcm2835 defconfig

----------------------------------------------------------------
Artem Novak (1):
      ARM: bcm2835: make RPCSEC_GSS_KRB5 modular

 arch/arm/configs/bcm2835_defconfig | 1 +
 1 file changed, 1 insertion(+)
