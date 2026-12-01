Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796102374;
	b=RJwdd4/E/K+bAaqETkM5F+eoEvOT9ZQdfg6rl7wh14JvQ4v/f9G9p4OhV2858TMuBA+x
	 LRperKdkIj5yKkliMH+d1jme/2v5QFzTHvNMC1z43OLbBGm/3dpoQl3xsTQAPMxH8XV6j
	 6PTyAtTCRF1BKi+VXgYc5Y/ljfe7xDFC/chkQFmBhtYwGfAg0yWwFibRCWvmZGjepsvtd
	 jTM1dhZttBOs+50KmvxCenYmwAf/vPlCvb3ooCYTaEZEd1GLlRSPuH4hlpbT9FjOwgKnb
	 Fz81h7HRyCBOXsxpUxocd78xeb1NpmFn14FdNd7u2o1QTr50vWnSOzRHZRPzHBTTrFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102374;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 X-Iguazu-Qid:X-Iguazu-QSIG:Received:From:To:Cc:Subject:Date:
	 X-TSB-HOP2:Message-Id:X-Mailer;
	bh=EAoEsztsg8fJi9qHua9DH8cSzZYLBtVHW8U2VXyyh+w=;
	b=QnvmH0FreqP+sjGhd1yi1P3Ay+fZ19iXGCrOFukgmkhqJ1INw31SInBvkIiIhNMPl8gn
	 PPVaHOuo5IJYuIeLzfMTjJN9Qke+xtFeo/SIKNBbZMxlVgM3t1FTbYy5EzXAi+M8AjA9m
	 4gA4ZRKBWiQvRCMAU7qqH6sjGA9OcPLYq6cEpQZvXRw/UxrwVw7SKRsKmHVgAVDMEqJv9
	 tsxb3AcbH9a78r33vynsiQDzN84OJuqRTcVPjwS8fhZAVtcur2ginDqSxkdPAxeBXuFPX
	 fr4TFzp6qSn9+SXEXyyDOkVPQ4Kr9qe97SOgBQRtNzxNPgXFFhJjZkh5P0cNZ+k4afA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b="xcqF0f/7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1567A606A31A
	for <soc@lists.linux.dev>; Tue,  1 Dec 2026 05:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b=xcqF0f/7
Received: by smtp.kernel.org (Postfix)
	id B0F441F000C1; Tue,  1 Dec 2026 05:19:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=210.130.202.152
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796102373;
	b=tdek+f/ddcs259GWX6J3UbRGE81iENwzme8DzUFz3kaNkzhwb6IvQk8pikmqaKhZx22Z
	 BrPVOvaFBB6N1LD68NAondZ3ceJq9RnCKlTXHNiQBu4A3XDq/CZSNpRe+umNGt2t3U1kc
	 odQfZWiD1AO87y0MTahJqKHlSxqVMnCIXMgkDxal4yKtEtFszE3wALerRZhRKcXqoPv1D
	 hXhUTKApPMkiuPYmybOw26LpaKghDb8n84rybbLtMDTvi295I5woHxzrn11QrekZ4psQg
	 st4d/eFuF3GJo9zFfSGra3mWuHCct5VMVIs/tf5rrUzLbrtQKWYgMDfcBZnfQ9g5HAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796102373;
	h=DMARC-Filter:DKIM-Signature:Received:X-Iguazu-Qid:X-Iguazu-QSIG:
	 Received:From:To:Cc:Subject:Date:X-TSB-HOP2:Message-Id:X-Mailer;
	bh=EAoEsztsg8fJi9qHua9DH8cSzZYLBtVHW8U2VXyyh+w=;
	b=BpgOEpH9Zt/E6jRFLQqp/Ifi62zB3yPW4F+YbHyN3x5KLA2VVIEgyPm7hfc2ZM6l5z8k
	 8dF5hrbGeyk53H4S99684v+ZmIHDdzp2wDTw317vk32UtaZR918mIxRSBN9dEddQsnZ5h
	 F+LYee8Lx3DDsyl8txkNZ+EQ8qAaeCj7JJp/mE6JyCsoxz+GluUt/GsU+VmNEIzefMx6B
	 QFhH7N0cAXa1eWUAMHtNrr+Kv1iFXsmaSr2XyFGFftLG6QhJst4kNuysvQNli8k7uj7v/
	 lIJO4iY4wVQpFnx5eeXbzpOzQIrjzTlVMbHPPAzdImZ9yx0++lWuKzR8LALVvdb5C8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b="xcqF0f/7";
	dmarc=pass header.from=mail.toshiba;
	spf=pass smtp.mailfrom=mail.toshiba;
	arc=none smtp.remote-ip=210.130.202.152
Received: from mo-csw.securemx.jp (mo-csw1802.securemx.jp [210.130.202.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B06671F00897
	for <soc@kernel.org>; Tue,  1 Dec 2026 05:19:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b=xcqF0f/7
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B06671F00897
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.toshiba
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=mail.toshiba
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:Cc:
	Subject:Date:Message-Id;i=nobuhiro.iwamatsu.x90@mail.toshiba;s=key2.smx;t=
	1796102364;x=1797311964;bh=o5frGZ9vaT8C5duzd3ZUuNVmJ5OKLUANMU6+urZQWD4=;b=xcq
	F0f/7p3WPgFbVtBk9cPmoVY/uTZanS8/yLXX0+tUx+KWtAdxEhirkl0UJn527uyTu+OPHAZDbcc4y
	VxJ23mojYos2wzaZ9P4N6e6PMXAerFpzarUlgc8lFjA9LvrSSLU4ktT5oxbdWzGJiv+EBFb88py7V
	aYtvyZquOh9gZ8JnCDdgClIkzl/Yi13ozxMWx5lXhhGpMzmyxmXfapZBkjNnwQ6eb7yO6tffegAqv
	SkgvvRVOBKPITVC7XTn45yzJtpUNVODdh+st6c6TqyoCSthj6U8iPRU7qUsapQGF09fopeGRXzb1/
	HK8/vs72zVUyKHLc79KuiFB8p7YLE4w==;
Received: by mo-csw.securemx.jp (mx-mo-csw1802) id 6B15JOPU3513146; Tue, 1 Dec 2026 14:19:24 +0900
X-Iguazu-Qid: 2yAb6Z6JvyPrOFyqIC
X-Iguazu-QSIG: v=2; s=1; t=1796102364; q=2yAb6Z6JvyPrOFyqIC; m=ACqs8XUi4eQB022DL1QKFSIfg8tLyLIjK/zTMYip7TI=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jdq234sMLz1xnh; Tue,  1 Dec 2026 14:19:23 +0900 (JST)
From: Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>
To: soc@kernel.org
Cc: yuji.ishikawa.x51@mail.toshiba, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Visconti5 SoC Changes for v7.5
Date: Tue,  1 Dec 2026 14:19:16 +0900
X-TSB-HOP2: ON
Message-Id: <1796102356-17768-1-git-send-email-nobuhiro.iwamatsu.x90@mail.toshiba>
X-Mailer: git-send-email 2.7.4
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/iwamatsu/linux-visconti.git tags/visconti-soc-7.5

for you to fetch changes up to e48f3be8dfd425fa431439758bc32b5145e2d9db:

  MAINTAINERS: Change ARM Visconti5 architecture maintenance status to Orphan (2026-12-01 13:59:38 +0900)

----------------------------------------------------------------
Visconti SoC Changes for v7.5

- Change ARM Visconti5 architecture maintenance status to Orphan

----------------------------------------------------------------
Nobuhiro Iwamatsu (1):
      MAINTAINERS: Change ARM Visconti5 architecture maintenance status to Orphan

 MAINTAINERS | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

