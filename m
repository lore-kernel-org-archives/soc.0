Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608545;
	b=aQNWR5svBsMYNtY8Oe3oaueIVRTYTXB3dpE7/MMSfVS9DnooZ2rbso45VRCjV6dCvm7x
	 Y/Z0z5vdj93qn+1ZjI0Gy99AUif6QHG6yLdnH6Hos9eFKcNaThYC75hDnBHfhk+Sps48l
	 ZObS9uWhi81eyoPgBDO/X3Ep4w2hwuq4YSrVASq5oxyDjcavCBSnw7T6SSV1ZISW0Lfi3
	 YHZ0Ok0RcdJ2AEG9Zsj0eFccS9SkTHKNvbzQ3B8VKxmLjYyxE3lAFdmhwTdocBVV+utYT
	 BZjQuaeLGrqk2l/GgZub/cU4QdnQL+fBhCiJilMrh3MCkWcvREszoOzLwklmlnf9hNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608545;
	h=Received:Delivered-To:Received:DMARC-Filter:X-SpamFilter-By:
	 DKIM-Signature:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=0Zhdw7M2hnDZG2X9DX7mlly6qSxCcxXLE3xZD8vt9/A=;
	b=aRS+ukQKyUFU+zcdQRxV4fteP5fAslO7hSdhFWPPgoVWb8px3YzFxYO5lliLFPfbqaj/
	 bLgX9LFzRYdRGe6lQgUeltSE6ootFtX3oFPo4N1qcZ15ipTyjSQLptymZ9dJpWUI23Hal
	 BMdUhuAOvrFxM14Vs/gFWjmYkqph6DbJ4rlcGVN1JvVBbnyT68PQAwvPJzqstNZaCAtst
	 S8gyRLCoy2bmRXeFx9qJ6ltDPhz2qPBu1OUjfsweGIdu2zn7TNh7IV1CLtNWXmRIZYVZq
	 xUnqNJJ3f7zepVjoZCcQirClxnrB0lrEdTarSWYM2oi6oXz8OaAR1JtwRyu7iebIK5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JQzrI53k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEB9606A31F
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 01:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JQzrI53k
Received: by smtp.kernel.org (Postfix)
	id 351A01F00A07; Mon,  7 Dec 2026 01:55:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796608545;
	b=Hm7ELf8QoQ/cRHFi2voJ4dpuvYr2KZiIOHDFesc6JVptas0BKKHW+pDSMN3Ng7rZ3Odm
	 s8UO5qeUa+FcnGxr3WJ2/yO+WHYb3CPxBGE6CkpIUqPF5hkBgcbuowyu8HyvNMxJqBpQw
	 GtQeQYzh2eSgUMVexXRmutKUi63RTA5+9phUBE9AaOqFLkETggjozXGST0e8Qh2xe/anw
	 CmLUMTJGTnuxRYpKvK5BvVm0z2FWipEvdYZwFtmuWTjuKik4mG9o89U9jnDFtBR8VwWD+
	 WvY7B3ZMKBT606yr5q5Xugkdb+79iE6YJS2hW+fuVpYkW4HXD4xokFzB7oECGPDcd2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796608545;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=0Zhdw7M2hnDZG2X9DX7mlly6qSxCcxXLE3xZD8vt9/A=;
	b=2sdOhG1mnITPAaIH4xE7IqiMXdPb+oCUK01G6dGhnQGWxloAWhVp8Nu5uKNoGlWHASnT
	 Iu2A2w1ZzFQEX1oGSTE6ohsIMMWw1XetSD9wDjG+PXxf8LbYlKvtvqHVinqA7YZ8PIEns
	 KSNrblB2E69xZqupj2sH75AYVlzIs6PxhZ8jeDe+UmQVs6Guw6/gzxw7rrQctae3Wr2b/
	 NoodgzZbLULS4rXY4lu0CwhRjFlL6eui4e++nVaQ5X/cOf0dglyitSkXJS23jIMbCFGnk
	 +IeTm+sD7Y5qzoViNV2MbS+WiaKNDOWToKMn6zhz/rl5LzKqp7z6PYFCZKlbPNBD8NQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JQzrI53k;
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 610FB1F00936
	for <soc@kernel.org>; Mon,  7 Dec 2026 01:55:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JQzrI53k
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 610FB1F00936
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=realtek.com
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B71tbfeF547393, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796608537; bh=0Zhdw7M2hnDZG2X9DX7mlly6qSxCcxXLE3xZD8vt9/A=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=JQzrI53kFyiwNSDIRkyEf3G1bYx2Ju9n89mIjdb4I7wCjL/9B5/mGUz6HDrgLjfG1
	 ww/9jlavL8mktYStiyVcVBpqN4HasGRA2IK+Lqt4hOycow/BFgusak8UEQJJiXVWk3
	 shUacL9cXeu8JRUj/3kFL4QC9LUILJCHv+Mdkd9IefeChCusXyx+ltvA7PkhO2SH0O
	 IibrXSAk5qjpHWLQLg+418zBbAQCKjgf9/c8dNnbkQORdcIWFlGdvqCH0GFlfozK/x
	 MGexFmqBl9LfXGhk3BeZV6T7PhVWTKiAkbnahjMZOJjm8jIO/AF3J01DIWKRRrywnU
	 U88x7lbV04eOQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B71tbfeF547393
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 09:55:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:55:37 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:55:37 +0800
Received: from cn1dhc-k02 (172.21.252.101) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 7 Dec 2026 09:55:36 +0800
From: Yu-Chun Lin <eleanor.lin@realtek.com>
To: <soc@kernel.org>
CC: <james.tai@realtek.com>, <eleanor.lin@realtek.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-realtek-soc@lists.infradead.org>
Subject: [GIT PULL] arm64: realtek: Device tree updates for v7.5
Date: Mon, 7 Dec 2026 09:55:36 +0800
Message-ID: <20261207015536.3176338-1-eleanor.lin@realtek.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/yu_chun/linux.git/ tags/realtek-dt-v7.5

for you to fetch changes up to fab8c0658782454266d6cae725b6683b23590608:

  arm64: dts: realtek: Add RTD syscon compatibles (2026-11-06 15:04:25 +0800)

----------------------------------------------------------------
arm64: realtek: Device tree updates for v7.5

This pull request contains a single patch from Rob Herring that adds
SoC-specific syscon compatible strings to the RTD1295, RTD1395, and
RTD1619 device trees, as already defined in the bindings.

----------------------------------------------------------------
Rob Herring (Arm) (1):
      arm64: dts: realtek: Add RTD syscon compatibles

 arch/arm64/boot/dts/realtek/rtd129x.dtsi | 11 ++++++-----
 arch/arm64/boot/dts/realtek/rtd139x.dtsi | 11 ++++++-----
 arch/arm64/boot/dts/realtek/rtd16xx.dtsi | 11 ++++++-----
 3 files changed, 18 insertions(+), 15 deletions(-)
