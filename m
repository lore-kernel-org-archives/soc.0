Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287680;
	b=wsFCjmmdaEVgNyg9XSmcxilZvk9wkMjkRt9RTxKLyfmqkKT/z1DEK21lFRp8LWitLhdm
	 iGXzRggflk3r0sykLgPLOs2g00BkwJivZkqoHJQtiQ9LpmyB1LMLST+dDY/6/truiT0NJ
	 sem994r5G7LtklX2c1CkNzKH2SdBOqZbLywdKN5NqMBjZpveZjT6vugBcVyMtycULF9Ze
	 5XwhSzVr7P2l1jCC8kUCjpYBHiwKI+EzPyStlpetCPYqFgPCxqTByLK8uYQCYNX4HXL+U
	 7yXgKnjAQcY4PucnhSGS0UT4+Z77bZCFu8lQKV0t4Z/VHmQP9Wu/7EqyPZkcKLX+13Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287680;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
	b=GoqLw5JwgsrZfMvgAcRd10KphgetXsZy+93G34sxQL0TjkLFlzPJC6FLmPuXy+gBzz10
	 +f7lLxklWPCl020ZAXCxTn/joVBchZQbzKQlLDm3hBZB8bV/4lIziwFOWtLdLqqZd1QqQ
	 j0zr458tPxUkhSmzw7AzRGyAawVjYzxX7djH/Fa07EdctZ7kXYY9Iqcmgxp9grVSh7C4C
	 HluCIyDkrf/NQNhFa1h659kIShQTFsV5k1auBW4dsKt6gbRDtqbU+3HCtbbf+i+MwspIB
	 Idn5M+lBuqVlBsJgvp2gJSpWmUEwu5H4+ALYZHaJDg5R59/3kjHb827ALx52K4q7eMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cxUojN5M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhfmjVyZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A32606A32F
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 08:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cxUojN5M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhfmjVyZ
Received: by smtp.kernel.org (Postfix)
	id 9908F1F0089A; Thu,  3 Dec 2026 08:47:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796287679;
	b=Xq6upLvY2NfMisjylk5KHeKsXbo9xoYZhhj3DzdQcDuQtDNL4FqkNw9OXpOdo0jVOMKb
	 AGna1enlynmOfF4SLafHCr6KnEoxcvQkqfSoga9iXe4KaSQ4IN6OpXH1i9RKUu04V1V6a
	 g4jUmQ3pZMBNysbCpKDQ++8OIS8h/tBuNSHB5UjjK9GlkRIhticecsSr1kTQLEk9of4rd
	 XsaXTt+/ln4Z5ZtQYUp/Pv0ts0ktRQ85FktpMezNeXYlhnxPVrtp5fKweV/8WgeYDCi+X
	 /DVHB7r18kR5VPrrUnkhvnCJD56oWmeB6S1rMkBfGrDbbrM15NjzNOcj5uFtpO70fVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796287679;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
	b=TL7pCeCFHJf0ykCLwXV1KGCLUh1eVoAsP2Ur1Zz1Y4zQfbwz3SCAHDmJojpuR8bVgWtE
	 TdYJ9gAX5/1p0MjazYv5sKNg254EH08yvK0cSEm8gZB26rNB7+dYwX1YZqvQUxldL2KW6
	 3DzNtmUXQV8s9uDIOKku4rkB0qc11jsBFB/2dE7Yrg7io+Fjlb+9usFg9UyLCuheFm0M+
	 RP9j1Wl+F97Ea0Q0g7sIe2cBNM8DNST8CS/Ie9J2OalBXGubM8uuBNpXr4kLr8YX/uyKR
	 ecGXqBDZVp2/FS6rV034h0lWasRFfsipyDAU3LAJrRpQkxgLvOaOTw+WZxrbjmQrgDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cxUojN5M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhfmjVyZ;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E77671F000C1
	for <soc@kernel.org>; Thu,  3 Dec 2026 08:47:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cxUojN5M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhfmjVyZ
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E77671F000C1
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kUXM607815
	for <soc@kernel.org>; Thu, 3 Dec 2026 08:47:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=; b=cx
	UojN5MBBtFmEc8ObK4cMLBlbNVGp+2BrtioANzAi6ZK6fDp80grv/r8UcbqcdaFf
	MtV5JcBbh8+o5r7N1OccvNBGSunda2NiBawbJlaV9wtrjx13tfQIq6hyokXPXhi3
	OrKdgRycBm0DQ6BZTKWVydEIRwgT0Z+JaBR5Iz888C5/GJ6ucNVkS2MSB/vuOqI7
	GJz8Qo4ot4aztw2r1z91q1+8EJxuOHt+dq3VsOOOFSaBicBLy1oPCh8IEGZ4pRE9
	p9xL5rIaK+5auOWfR0OhU5aj8dLjxCpZGdyWiX86PltRRF39t53QQhTLYcLIbuHX
	nBHPGP7HIWrT1DtFvFwg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdsjf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <soc@kernel.org>; Thu, 03 Dec 2026 08:47:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso1577456785a.2
        for <soc@kernel.org>; Thu, 03 Dec 2026 00:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287677; x=1796892477; darn=kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
        b=hhfmjVyZhYg4EZW24M/CIN8GBJkF/IhxgE2vOdnZsq7uyZhLHC2Q5esWKmzZu0lPdy
         4H+et53N0YrHK3BHEtwAcANY/PbU37hJecdn2Keo9jRB2PvMrBnWxvSHkfYr9CZKY0G3
         FQ7QZiL5ttnF8EUTIBs46c7i/oePQlmNofhTLGlEFX1HowIIHGagW1u72O+pHtBxwn0g
         c0SuqDa28yIlRf62x0CyLolLidqGFtBs69PBncObz+50tQeew/Apgzltf9JEAX8ooXYU
         N48LVflmYuDc3xGDQeas62VIZdmVpO6u8vrhDDQGnxTzBj8ftCxP7X2YSbICHfez47DW
         5y9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287677; x=1796892477;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
        b=fdNTh5RhcAMft/5CN6qyRciM4F8aAO+Qm7M1TPW4CDZFkSSfUPvEh5qo/yFjrxioS2
         /bjCtj2xcFAx5M5yjZ77/KNTAyAxNDjcaOJXeaFg3VxArsuz/i4kuI9T2J4FukY4z3ar
         hTQcfkzRGQHBfE3kSD164xA5f6BFjjvwEUdb5+GJSpfSmboXKTKPbWDz8HB4x7iMVSrx
         6hSmp+zloG759PJTEw7109BewD9nYV1rVD23NjnIztHHP7dnDwm34o4iX42kuk8OQ7DN
         PRDxtJHM1I5+vaw5aj/R+3JMjZw7ErbnNuAPlCVG3Lj8O3I9YXo8r3gGBP5HCKYdhhac
         JkWQ==
X-Forwarded-Encrypted: i=1; AL+hErHHaTOdhLLy0Oktm+aTPlT95tq0f1+wlxeNkrAcKMxz4zT+3+gC1cdU4coIlbdluQv93EY=@kernel.org
X-Gm-Message-State: APuU4Z9GYOt9v6Q/M7IDlHTfouTmR9ciYi8+F3E1wp19TboXk7WH4NY8
	qaep2wJuPjYr9SPlRGxTBEZOX4Ck5s9knp7/msjpr9/udu5Oae8dKpauMBhdh5jRjvxi6Yc/JvN
	BGWcwh44i/41hr9q65WwhIqj1mrz05fxTAyinkpy0OpFjeDzp
X-Gm-Gg: AZFdTZeNru5t6oGmO1LgY6KV/ttpsWYD4Hl2fmzrQ/NqRPuum//QaGlLwxhK3nq8X/F
	82greWb9UB6jpiQvpLVu2Dss4rZpy1iF4U1Y928Rmnds84uyp9wAgVsgSEeFcM+qOe8Fpg0Nt/G
	sPrwgzB8aVfiwck7GTZt73CXRT1nrwXJFEV/q3teiadTfEeIgReDzqG78gc4dZ3huGvG9VzRRUM
	WNpmlCnMK6aDToE97QFUyWCc81CpSCKTLtssw9k36Dh2R3GsHmRjFwasl1yKgW9xrwdhvEXRRhy
	3Si3qi9Q09+dcRcDQjsYkdTQX+JG383Sw5AlyQB913U2zdkVjK+bdd/dWqy/zx3RJBpuUkY3z9Z
	4fOUUBXBENE7DJJExq8BB2sxu1bjDyw+dDrjaePE9e6NZe30W4cqaFW1LzHgk0s4oFZF9IeqT0H
	YGCls9eoQhgpAOjdQn+fhLbFQwQaUS16WqackxmEfA+UxWqPB5lfC1S8nldcJXAOV73G7MVpjkh
	Qc=
X-Received: by 2002:a05:620a:450e:b0:949:a13a:34eb with SMTP id af79cd13be357-949ba966a19mr8286895185a.29.1796287677093;
        Thu, 03 Dec 2026 00:47:57 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:949:a13a:34eb with SMTP id af79cd13be357-949ba966a19mr8286830685a.29.1796287664915;
        Thu, 03 Dec 2026 00:47:44 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm17858070a12.22.2026.12.03.00.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:44 -0800 (PST)
Date: Thu, 3 Dec 2026 09:47:41 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] OP-TEE fix for v7.4
Message-ID: <20261203084741.GA136796@rayden>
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
X-Proofpoint-ORIG-GUID: qXza3ccRVslk3X0kcRLLuTY4IYleu6li
X-Proofpoint-GUID: qXza3ccRVslk3X0kcRLLuTY4IYleu6li
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b112cbd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX5mlWXNREMLR3
 cej8E5oMps9hcQJCRIEERe0pBhWwM+IqRCwJXCZkjY3uyIBsWdTwKAq2ZllYey/tuSTMILEgOlE
 uNRiesLUNHhN/ni1RTAxUgDHeRVRe48=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX8C9/U1rcPKEd
 uxZFojET9zbMfgEF7+vfpWtubBsb1HgkxpHm947mu9dNDMJKeXhuL91Kn0LRMsQu1XrW1w6B8aq
 BLXy3iJhB8ph2YE8T2hz+sC0W1yFU9fsODw2yKRlL0vDGTvUMFHqHzEVaV4Q5QxFAqkUaIQch3T
 jqCDuRCGZsHAG0I12HSTJ1HAfCOM6ww6eAjYDyjkowx2WZs0bZmvkDyTxr7pDpzw5ckQsRxxil6
 OkWSfx3JoxD/EwtinLJH2uxlELqLkdogWWoAvzxz+2XCPgkICRgSr0ZUu6x+gbf2qtn02lCTDUC
 NTHqnZ0oiGY8UDr1fjG8J9QBrAqsCUzM8uqhhoikw5dCUnLK5NO3hq4OvrxCixZme4PghQ6kvQP
 Efpk8c4rctgEFzUz3Y0iL/V1MwrJxoo0oDiyp24VEVB8xCpalZAA3yI6pyxRRUdmWTGP0wq7ykG
 f9vhq+VEdALIEEV4/6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030034

Hello soc maintainers,

Please pull this small fix for the OP-TEE driver.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/optee-fix-for-v7.4

for you to fetch changes up to a06ba9d002b09160f99b19996ea244726765811a:

  tee: optee: allocate a bitmap for all valid notification keys (2026-11-03 18:25:19 +0100)

----------------------------------------------------------------
OP-TEE: allocate a bitmap for all valid notification keys

----------------------------------------------------------------
Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

 drivers/tee/optee/notif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
