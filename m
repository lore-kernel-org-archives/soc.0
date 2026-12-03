Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284275;
	b=nugsEEShPFDhWlIK4Si4DPFOfMYT92j/s3Am2KMUmMqMFFuhVSRJ0iRJuSroRZqkdi1T
	 TDz6NVEjEXM4A3Dl/dIvvBZeVnYUM9vC3TPBNMy1IRzDUJ2l9ywoj1Atc3jliuoPUgCjR
	 thLbmOqB1gqdPaaneeuTQ6bL9P58d263mybS8kD/WhmJWaOc3zY9UYPD2KbOZp4rreALT
	 zLFG8k7k2F1/Z5+xXShKe5n55uSmeTNnqyZgEAdWv9q43gb8LuU31PC1ur4cYFsa3xMzb
	 GJDp5rW9kxHRmJ4svfXNbGqQueGFZrYSjz01LLsiUGJaq/aHhCAukuiMY12R7RrTiNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284275;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
	b=KiVDpVtNPjxW8CHTJbn9MUUSnHCeKh/RuTsZIXe8d6MWOGlhr5dNMt557BmKxnGQzsK9
	 MulbpUmT5cT+y70fYj10d07DYx2ukLH3w8PgDkVYXOioT21q1d9gnjCLhBw8YKN4FEiDZ
	 rMLvOFNwRScR5p52cJeaOVksh1TZNsen+DO1d3CQNhShzNfAUJ0oTGe+xHlqZkG4mz68R
	 IDcPL1tpptVlRLlcs3y4H1xJ3GIzcBo8srNxRQD/rLfW86fzrC8mXh01qiYKGp8t2KXG7
	 +IiKy+wuvQaGrxLhkCfx2uV+TCQOUwA4NhMhkYs3D7V1naAX9FrX3mlnfXDH7+jTxJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Udns86bP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbH6a5mT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDCE606A335
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 07:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Udns86bP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbH6a5mT
Received: by smtp.kernel.org (Postfix)
	id 01E2A1F00893; Thu,  3 Dec 2026 07:51:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796284274;
	b=TNAZ6Xtvwfb/02zqAX3qCeSabIXpTZigF4NJ6m1AThMIEfb3iafy2iDUSrlYgpAY9BJU
	 QnAcjIsZjLBubtg1249HtDaBLO/QypyF+IVlpf7xjJIru6gIzkWw1IjMMFAbgbzIb0QrR
	 IK78sY2bQ/Y50Yjx9W+p6ZcKDVRcjoxGwJsBXniaiiE9ikECGee2XhDDZQq2935LCLMsj
	 Zy8G9AXoZs5Fi7WKAayrnLq8c394i9vLG644WjCIu3oIf+T7FF5Y4famt2Jx8vfRu2IW1
	 dLX5FA6ytJgOSBD5xi73SVH53zg2AfOC793Jr1JCGLgAmDrwp/PNNwdY0q+Fm81KXmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796284274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
	b=N2WZJZJFn1wIkbU8z2UTG3ygbHcJ4+VxVSPXum5DhQ85+wpWSMUstPXwBws03bSIIeoi
	 C+BFWKY5SQqYRxxn7u7/tdk+Hqrq+10fsFPTHgWBTGNe/bEgiMRmESqdgVKpWYsINhewA
	 KuB2p+PDzLEGzWze5T1t29OLCgaaQSAobmZICEIU9ZOr5oOYwQL3vDCeL8kMxZUl3x/pw
	 ecLRWkZ4BKoFbHEnx4h3Jxk6vPDK0ktAxyL74lHoLNZYcF0olh53b5zj4esNL75sM0A/M
	 us4cbIKnPhOTzIyJgHVNfOYzzhFjVr9zS9IB2V51v1zVEcXk14siL5klPflxm2Oj09g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Udns86bP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbH6a5mT;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB9A21F000C1
	for <soc@kernel.org>; Thu,  3 Dec 2026 07:51:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Udns86bP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbH6a5mT
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AB9A21F000C1
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kTeu2685571
	for <soc@kernel.org>; Thu, 3 Dec 2026 07:51:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=; b=Ud
	ns86bPOKg7/bJd3LVQNHjjsYXEjssdGY7BA87A+Szj2UOd4j+YxzxgZpIK0zJ53K
	nQhqpyUMuLV3AjNb6+HeGDtS2JDxyaS8lmtX7jQwh6R0wZi8isriJzGsfkDcOp/C
	UOpKnP7ajZp/RpOxvbm1ASn9v3175GUchDdA90TQVHU3P0z7z5TeYrVHWIT5UMJR
	e+O7WXGsFZQ75EPkCTZWZxYsPrz9tbdowzFu6rPh9mSn9eMSX2ezKI/vWYVJUtBv
	T8v7gc/Ryd5gosp4Ehbc0X77OvErAm4KCN4DmwpkuGJmvPebJxLYhiLZZLYAgd06
	hbCE6fBQyKuuZuf+LrQA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypby24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <soc@kernel.org>; Thu, 03 Dec 2026 07:51:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so739784185a.0
        for <soc@kernel.org>; Wed, 02 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796284272; x=1796889072; darn=kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
        b=QbH6a5mTdffQTS0uyMtGvO6QxV9ujdQmh8PCUcSfUu+q2WIESAoGLkX9Sqexa+ofkC
         NWwSzP2GnO7KNIY9x9oAbyrVbKK6XcK4ztvzy9U0XY4BJLqKzkmDmxXxdI9AzbSyeSvX
         0F4aeR9lfvH0Va21aZ7VKGl2rNHExQ2e6IIz0d3x8HxGAxpu+GOKPb0t0tLxOw4JmwPa
         6iGfQFWreZUIblZlJDG9CGohUC5MmjhkZfb9b+pbs4LRVkrbnnOczLpZVAthlsIfQXaK
         vqYii22RApM5924Yrb+GQxyJwOgQqAEn1vzdGnaD+jH69Znlp3jRlB1/EGkXqSgam3nA
         SK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284272; x=1796889072;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MK71kKctT9vcPX67FUGFnIn3sPvOikE/3hduCgDfV4Q=;
        b=YGelFM2jdw18ostEDkhJd+DMKk51GyhRWQdf8VlOGx/EqnkpqyJeYpbfDNeTQTcSgM
         Ybt7vTkiWqvtZt/ILLFWTml5MRIj/LUNJfORuvYJLEQrFlwkChnNgsgdOsUbWapS8/Nk
         kjO22R0Dvxf/sWThDh1g4A0IN6x9dNXbArPVSjn31lruGUk/xxTPZsSaDx8Iy2Zl8UMX
         XsWPgoN4dZmeaPVxNiY393RDtTb/5D4ypKxbnG1UeYoAVUJR5Jbyluc8cz/M+hI7tbA6
         bNYb8QtHKKRYBnVfNRaUoZRTDoGaMj/uDyisiCXdvyUvoN6eyVkE1OHpmFoOTZyhcHwk
         k1ig==
X-Forwarded-Encrypted: i=1; AL+hErGW6MWAquhRnE7R3fLXm7Q7a1JdZAk9SiMqpx9U4WE8tejgEoIBIv//xmkKjo9G9O0T2k0=@kernel.org
X-Gm-Message-State: APuU4Z9TtelWNO2S9KHyUEwAORvaS1AVBX8BHDct3Ckl3+RjqKQ8LVqp
	u6Ei9QoFtL3hhGJUeuqOBJc34vUySeRFrNwiu6uCJWpUC+rP450As6d5+0ax8+VtKLo8neJHfil
	SqD6hXT+KyVq3ta0xjb/OOQfDDtiwP1j7tcC3Za/gqcuYf+09
X-Gm-Gg: AZFdTZcAS6Z8z8nAuXa+vLrCK7aXk1YSvv/MOdTY/sbfbGYBu7sMptE3oj6YKkfQO5A
	loVV5MrvxhKmyLkTkTbBmxNPAmVk09QI6woD/dynCMp6qH8zmaaJE8cZ68hjJE7RyXs7OFPcdA+
	f3TV5gqwX42DVSRCeFSRwBFrv3WJRNGVr9E5Qjl0D/rh3YvH9Wb23+zZEj1RBJ4QTL7HbAe5XZF
	hjO3fxWQUI4XPjFanZ7AEpH9juiaWCASD3sfhny30ugYI9LBCij/R+/zxlky6J2Qv5UF2gisxto
	LZlAFzwB0mtygPtWe5xYbPiK7KDsqRRQlMnoy4LAew9uHUywOs2inHfnkeiIkx5zyIlYjNoaKXH
	qwVSg6/33pj9rlqyOxLLjr8hBE9n2c2CbFOktyeHyYfvh8jZ929kLLqz1C/c+CCHiySFaMZBw9z
	M5ein90mNwHJIdWTYQ7M/MDKxR8bjYWCHUet19dbmPfrPTloS65P2ywD+RFkU2jjT/noTJ01GN7
	24=
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr7814445385a.71.1796284271655;
        Wed, 02 Dec 2026 23:51:11 -0800 (PST)
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr7814442785a.71.1796284271169;
        Wed, 02 Dec 2026 23:51:11 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1419723766b.45.2026.12.02.23.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:10 -0800 (PST)
Date: Thu, 3 Dec 2026 08:51:08 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] TEE fix2 for v7.4
Message-ID: <20261203075108.GA132277@rayden>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfXxtb9bxgZViOZ
 /jOIKOWwATN94Z7TWzmN6lVWV7uMrPWfGRfePFPLFyOSuGDJD1pW0l2465fQxMzhYFixLHkQtaE
 uRSWu3cfAc/kOfnRXZJf0UxYv8qVk9Y=
X-Proofpoint-GUID: SC-t4JmNu0SGtSGuHkZaHBujmPAfX4Kd
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b111f70 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: SC-t4JmNu0SGtSGuHkZaHBujmPAfX4Kd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX/FQ+Ls7yBS97
 7lNp6qfqO0NTTZHbI9gCqm2x068/jo04tpMcO0pj4Dk2VQ96AmSc02tj92xREa6HA7MtnwxOMQt
 ayQY/ndV2o1ZIL4Xk5FKbhzvcX10gxOa8A1ecAPrIhV30myI9x5k6NY6OMQRPNF4X8uRzNKaczK
 XZnf7ENUcKJ7DzgOnQTVcljeVHyU7Qk3FuGuMOtizW+s7hAS0mvLyW7C5d4bd/ZXMGxHvYPELGv
 Qum8gX9ZCKJBxRuOqCGalrX1a1PA22cCYPpJebzWVqElbwafJSYb9edizVsOWoI6xs2WK69IsKf
 r5ZIe/V8GpyYgj9l6HjZku7L0+iJe7X7D80a1LIoYKLF9cyX90kBo1FfQnoooEprr8T5+H7MyXM
 dPwVCCFK6sHthgFyCUM8UY2cDCBpsuAMupzkWDg5JpLZOHUifNEnRzvkwWJgPnAj9yQZBcK2gs3
 SOmF+d+WjlxAMHI81tQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030031

Hello soc maintainers,

Please pull this small fix for the TEE subsystem.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix2-for-v7.4

for you to fetch changes up to e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5:

  tee: shm: don't warn on an oversized page array in register_shm_helper() (2026-11-05 13:41:58 +0100)

----------------------------------------------------------------
TEE: don't warn on an oversized page array in register_shm_helper()

----------------------------------------------------------------
Georgiy Osokin (1):
      tee: shm: don't warn on an oversized page array in register_shm_helper()

 drivers/tee/tee_shm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
