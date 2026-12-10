Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946646;
	b=N5PD8QIiu5IN90eTVbwhyBcMvIqbkGMtVEs7aayeFZjpe93VCaBnV/WGN2XywZT3JNPG
	 bwRpxUuQECne0atf8pdKKDWb6aDyXqy1JoCI39rHJhVz6/ZT2Xfhr9g5E1or9yo2NdNsl
	 joD5w2yzN54FhLIxQpkDVkwxzxTn+UnAtPnQEt0kIShUf9AhV27tOwm8BUwrV1HhHYWWF
	 BYmhSXPBGDig2+eFPRVUSVOzdD25GsiQkpy6+grPKdRYd6HYHfKCX8ocnoSC+XMx21vOJ
	 GKHzufl3ncJxb1Yq9zbaOyRBT2UinsvUkV5uHIBU4Vp8HfYrxotqQmSnYsr00mdo1Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946646;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:DKIM-Signature:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=IAKUAjkpZszAJRU71p0oZr4qGKBvnPk7xEnwp3Sa/dc=;
	b=pKZPXjPhANUvvYCEMNmVRP+tghlIMjlAzrIuvXK2iGhYoExa0tv6kFde19a/e6YouIVd
	 zDShHnoMq4jtbEEZs3UIUvShY9BRKeSWjH/HTtXMeT3E9+AOk6hp8Zq5Qm4Mu144NNey6
	 /wXxKhlGMp0NooBFT6eQRXZWqkSMfQFdlfXsSm70b5K5ApkAkDlynN0KndFs7apl4z+Ch
	 hy6c7+lmvDbs122OOWhlPDxFxPvF9pj6ELaiRNRVksxWpDvKuKxIuzhNSXmuNXRm6qANL
	 a0sMJblVYhABik8SsPG4KrXKFdll1PErZJQ2yr4Hywp89NsYSMX/MvMyZy7JuHuAD6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XNtKBVBW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A00606A32D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XNtKBVBW
Received: by smtp.kernel.org (Postfix)
	id E4D241F00A14; Thu, 10 Dec 2026 23:50:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.217.99
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946645;
	b=E2tb5iQyrLzt2Pv03eJ3O2SaEoQtzr7K12mP7UtTU5SfuZVe5kJ6c5Nwcq4UXjCOChe4
	 9Q+INSVR/T/88+NTjZ2j1feECvuX+agKg17UVwKUTBqHdGcwh2PBs9iz6KtfJL7DDxOlZ
	 NcqpYrdlXA7y+B2m6pFVkax4vOSlZv+hNYQybQY/bOVhs14h4/0ZdYIjx0yLg3SCgijzS
	 ImesIhFxgAkukXemmSkMSqfXX9vCdM/PXOS6kqkH+uTolgUcHzYNl5ITQ0MQGuMBD6fa2
	 oZQU8MI/iZgE5pGrnY+DSeGu3EBwIh+/MT9ZOMLksdFRZ90pOy7PrWKRZftGFReVgpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946645;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=IAKUAjkpZszAJRU71p0oZr4qGKBvnPk7xEnwp3Sa/dc=;
	b=LUsTwQmWgP21Ow6QYVEnmXRXiQUwBrkUvQEAczP2JZwikgBxczgF5aZbGnmDYKBPcN7v
	 7uCb2AUBA+GWajJHcFnZIanNISAtgfFvxIIx30rMh+SHGdS62zCpy9rwAwB5yU2Ubz+0j
	 hEYM2qx3Kmduarkr3FghSFwhnusqLrZII3rkxKaZytV8Kt9VCr0mdFjfmwRJMkAxJ+MTg
	 B1hyYIIzt666647DKb2y5FkqeWj60U9xon1n52ZjDHgeWenbVHdq376S27vtK4STAqSM2
	 reojGQoPXNhyagPdvyAAUkmAJAbLKaCumktK39Y34WMvbH/gvpwj/82+3JsX72APK5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XNtKBVBW;
	dmarc=fail header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	arc=none smtp.remote-ip=209.85.217.99
Received: from mail-vs1-f99.google.com (mail-vs1-f99.google.com [209.85.217.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B52A1F00A10
	for <soc@kernel.org>; Thu, 10 Dec 2026 23:50:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XNtKBVBW
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 3B52A1F00A10
Authentication-Results: smtp.kernel.org; dmarc=fail (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Received: by mail-vs1-f99.google.com with SMTP id ada2fe7eead31-7d65662077cso260300137.3
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946644; x=1797551444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAKUAjkpZszAJRU71p0oZr4qGKBvnPk7xEnwp3Sa/dc=;
        b=VhHfbKmTGE0CkTD6dzdCbj04HxnldIq5kgwyfVJLSU20JpUy/POj8OI0VBpLB/mOeU
         qKTxJNwSMx2y+j6x1P+V6l/II16keDtESo92OEs9bZI31tgNpkaSuNSHZ8FhZM5f10+x
         DTXblDZqF4RH6FXYaGzlEwjfxgUpgn4QYsBSdins7G4g2Vu7FEBRlfGhL1LCemWxOdvP
         K59D33kP8M5XvXXRcX5ogZX7icQPWGJ0pr9kfsaVo1jMD5qGpYJmFf60MV2xUvGuzDoN
         U9MohL8naphYfP97LNg9Tscc0DTYkFspzpBuhvZi9gj5hMZp1NgqI0krwkPX4aVbdslp
         68sQ==
X-Gm-Message-State: AB4q+uEi4iKAo24zRhPJWJCvdubxPZ+VK5FQhFA07Rvqy1aqLjdJgmah
	RKZ7HmKPhAKd4DIsugOWsvThxqPftJdTXPQ35McgiafnHTZcJVWACvrysassvcoEtweOIZAGEdo
	EBmOWEnKzRzkmk13T23Ab03jOBjoz3kFEDDh4ay3VDUvJuowyRBlK0YzGff6ySS1LqNZifyVRC3
	B0iMdObm+A9NhAKKk302/NUd5Av0bY9VyJlD2F3ifvoAdu6f5v6x7f0JDiEMBIlUVn+O9ug68sT
	uC7Dw==
X-Gm-Gg: AZFdTZdS7Ge0QW9A18lxY7MKA4MWWytujyu7D8HTaKCgxkj9nZYYbcl7mHFVXMO8FGg
	1NG+e+MkNVr735m1OefbZcHMOpyC0aYlX/PhfN+LZgfFOkQXhTN9jQlFoFa39pZ602cbAC969a5
	MmyZsVVAfMxq724wz2oRhVl9FCyb5rwR+u28/Hb8B6eXIQDfbxZO9OpZ0D5PywOF1Rb7oGazG3u
	L2jhKdAe2PVgwbtrLPN4GhbFpjhZIpifUGsQA3xOH3j7+/sqNWe17tLusrxAcIam02eb5k0XIpD
	IyOS9ezLCWfbHGBD4dNg0pUXzpjocE2UWXMYmKudoRXLXS2gyqB96O2Yt9HYYflcDJnXDmLZWDW
	ImnpFCe8R1+JsfHhW9c/yL/PfYzXKYrMyZTUr4ulGuU5W2r/RfqAh9JzGvhBG0kYlh76SbJc7nw
	fLH1gaJspneoQdR6mqfMWojQU1BS9X5SdNXmYDDTYM
X-Received: by 2002:a05:6102:644c:b0:7cc:971a:61ee with SMTP id ada2fe7eead31-7db73234810mr711316137.10.1796946644119;
        Thu, 10 Dec 2026 15:50:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7db72d75453sm4316137.10.2026.12.10.15.50.43
        for <soc@kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so5496161cf.1
        for <soc@kernel.org>; Thu, 10 Dec 2026 15:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946643; x=1797551443; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAKUAjkpZszAJRU71p0oZr4qGKBvnPk7xEnwp3Sa/dc=;
        b=XNtKBVBW5fcZBWQdybuIg5OwsQdst2LsjIP1HZ+nOWKtK8a4dcTYUkDKBJ9MmtBZNw
         sQD/Bb3vc2dJI6gqKmjaGA7SHMmQJvdWdu3FYaFM+cwy9ShBYSYSQQ3Wf+h0pNox0kf9
         ZiQDNmdKVijKg+mmlulB1L9SewlijL1qKwKsQ=
X-Received: by 2002:ac8:5a07:0:b0:55c:6662:8f29 with SMTP id d75a77b69052e-55e9907e10amr23358861cf.25.1796946643398;
        Thu, 10 Dec 2026 15:50:43 -0800 (PST)
X-Received: by 2002:ac8:5a07:0:b0:55c:6662:8f29 with SMTP id d75a77b69052e-55e9907e10amr23358371cf.25.1796946642734;
        Thu, 10 Dec 2026 15:50:42 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:42 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Ho Jie Feng <hjf3108@gmail.com>,
	Wadim Mueller <wafgo01@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 5/5] Broadcom soc changes for 7.5
Date: Thu, 10 Dec 2026 15:50:20 -0800
Message-ID: <20261210235020.1277655-5-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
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

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/soc

for you to fetch changes up to 7e987df82b4e02d4c742dfdf4185593cc0536302:

  ARM: bcm: Send the BCMBCA CFE wakeup SGI directly (2026-12-07 09:47:48 -0800)

----------------------------------------------------------------
This pull request contains Broadcom ARM-based SoC changes for 7.5,
please pull the following:

- Linus adds support for the CFE-based SMP bring-up on the BCMBCA
  platforms, with the new brcm,bca-smp enable method, uses it on the
  XG6846B and sends the CFE wakeup SGI directly

- Ho Jie requires cpu-release-addr on the bca-smp secondary CPUs in the
  CPU binding

----------------------------------------------------------------
Ho Jie Feng (1):
      dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp secondaries

Linus Walleij (4):
      dt-bindings: arm: cpus: Add brcm,bca-smp enable method
      ARM: bcm: Add CFE SMP support for BCMBCA
      ARM: dts: broadcom: Use CFE CPU bring-up on the XG6846B
      ARM: bcm: Send the BCMBCA CFE wakeup SGI directly

 Documentation/devicetree/bindings/arm/cpus.yaml    | 46 +++++++++++
 .../boot/dts/broadcom/bcm6846-genexis-xg6846b.dts  | 16 +++-
 arch/arm/mach-bcm/Makefile                         |  2 +-
 arch/arm/mach-bcm/board_bcmbca.c                   | 88 ++++++++++++++++++++++
 4 files changed, 150 insertions(+), 2 deletions(-)
