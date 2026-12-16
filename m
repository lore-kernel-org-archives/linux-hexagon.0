Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460789;
	b=YKPGSICAjUeV4T1+njnwWpfR3hGo98Zobg2JGkk59+0GC+8fpicQvVOv4k1oYsrs1H+b
	 qJjv2nobQSKlVnFgZ6VeYqag0iekkvT2t4M2FmhzFUJ3XiMtu/3S1K94CQfDU5E4P+miI
	 DpZRZtvTdIvRqfAnoGy2mRNSosfjez4yVjj9+WMRXaM4+PLcG6AuuMb6mdNu70S9ul6Xw
	 lpYY36tcF7YlSmmGLVpEIl4AZxKXMEPt9PeG4yESp7iKOzWTGRLgdqJ49uIC/xzZGqLYg
	 WMIRhDILUHtvqxI68/xgS/x8yW4s4XZMJuy57Xij9XZmiV2oFEmsnaR/R7QAYVBZbhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460789;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FK/xD8G8sEEdntMioGIGlfKW6Btce7Q+mhJpBLGbmf0=;
	b=bWKmGUn41xO0hs6/yXixuZmuCA38UjHLok0ja9fYAWiIAJrNvfpECtcxywh0hWBC4YLm
	 PIP0CYKvFcMzHIoV3SiH3NgTdiOhmbFGSqGeyS8yvpVNvRwUtDNWeHdOZl61d9tS2tN+a
	 VWfMCF26tXfRfiX4gxOkXQoCamSAY0k2TTPIAXIBSwvTLXsQi+CEZNfaF41vUIs7I6dWC
	 TxJHUQDPPcDN+mqu5pkq/E4nndukfPfCiJovvBJswvKnAhUGtVzlJgv5gI+ZwfkJ9Ln5B
	 R0hqaTPzKIGStx01ocmZfRShU9rQx++icdhXr2sDcRDLlmW/EjFcBwUEYp3lXkA/imQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlb7bEOy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D702606A320;
	Wed, 16 Dec 2026 22:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlb7bEOy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797460788;
	b=3uDmPmTzlj6nTGFTsJOk0TFpLJtObm3Z1G5ZfV06Q/muFRvuEi2mzhtExVgSoB/RsFME
	 JS7PY0mv8hkl9+RhpjwQTn/EDbgHe7yZFSOThWIe0UTfQTJAwg0wP9nXePon4l63brtMa
	 eFEGIJYnZjCZfRdYDGfGOafYeHqYoGTma0wLqylDkeR+VE7Wi+sy9HPrqinTq2kWdSM3U
	 5RvQxktcitRoXNEo+uxvTuJiTXBbGREGRxpJ/rUIRYnQR11jmiVzuy4Sscm3fhRcHqqN6
	 blXnhuNsPzn8a/hgoPGp8PhxTnxVQrZwCDDa+K3xkfB50YIWJVINbDcSZN1HNZeqS9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797460788;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FK/xD8G8sEEdntMioGIGlfKW6Btce7Q+mhJpBLGbmf0=;
	b=CVGkkc4nRjx0yz90HgWOxWbOyDGqPAcBlcpMkr2CO9aXGGN4R/ShLI1fJwRLQX04lGF/
	 ERzqhnqtzk+ANGNxgPnCwhWbS/zQXf2ejfaKOtuLUMTlg2dEwVjzWwSlz1Oy1VZxqiW/y
	 iUfAlNMSnJQ/2hQBPAmdQmheJT+tgq3r2vTPNWS5HpE1kbjpN7RagLwl4UfIoVA7O2Smb
	 PLv0WsyG9Mp17u0vBPX9P6hZkr2kEUiUuqPVHDq1sRPgyrM2IkbvfhppI/nEc3btmC3TM
	 F8r7G+wweqprUrw0pOYTxVRmr9bRtqMNhc2iUaid9s1KfFTGyZmqRfzHc4HcSDkP5gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A16D1F00936;
	Wed, 16 Dec 2026 22:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460788;
	bh=FK/xD8G8sEEdntMioGIGlfKW6Btce7Q+mhJpBLGbmf0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dlb7bEOy86CjX53XK6no5aOPhgfcVVa2qcZqiTnvpwpm7Dyrwg4QIMYkvm5wJH5Lu
	 BbhWvOwVmnwNv73gNnOI/XnlSbvIjt3ng2KX/2bOfeqO3ksp1clT0ozkUP+IIR6GDO
	 IV2bGO/O0WF37GYudmIr5VZ7NDoScgPuL1OOVclkyGhB3ox0DquY519DvvSDdeAtvf
	 5MJYxuLFERG5sL1u+KlfbpSq6aobpcWKk8u3LrtCo1s0h8NfOi/ti+DKbN64oeWXDF
	 s2dk6iwH/nItUjK/D/AG0xrACDnyjDxcx9DEzFJ8qRWYxucGdoSbt9OFNUm05XSIOZ
	 7huO9THSs8kMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD7C65492F;
	Wed, 16 Dec 2026 22:39:47 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 16:39:48 -0600
Subject: [PATCH] hexagon: Check for allocation failure in pgd_alloc()
X-Mailing-List: linux-hexagon@vger.kernel.org
List-Id: <linux-hexagon.vger.kernel.org>
List-Post: <mailto:linux-hexagon@vger.kernel.org>
List-Help: <mailto:linux-hexagon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hexagon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hexagon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hexagon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-kbug-l2992-v1-1-e887a09be428@gmail.com>
X-B4-Tracking: v=1; b=H4sIADMTI2sC/yXMQQ5AMBBA0avIrDVpJ9GkriIW1JRBSlpEIu6uW
 L7F/xdECkwRyuyCQAdHXnyCyjOwQ+N7EtwlA0rUCpUWU7v3YkZjUMgCHWIjyRkDKVgDOT6/WVX
 /jns7kt3eA9z3A4yKDE5uAAAA
X-Change-ID: 20261216-kbug-l2992-052f22a0ef99
To: Brian Cain <bcain@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, linux-hexagon@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797460787; l=1440;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=SpJ5smtG3dCRoJ6KzErUxMdlzThlW0Wb4OOipwJblBI=;
 b=B1ShzB4ppdjFVL30TR6m/cK3uN2Xr4xBXXPUEP/VpemmGBvT//By9FYOosoX4r8kq3B56kea1
 8IwExigF1ipD6UjdVcDgWwl7v/7M82Yt4e7klIugJ7p2QRPVN04qhs6
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

pgd_alloc() copies swapper_pg_dir into the page returned by
__pgd_alloc() without checking it for NULL. When the allocation fails
during fork() or exec(), this writes through a NULL pointer.

Return NULL if the allocation fails, so that mm_alloc_pgd() returns
-ENOMEM.

Found by a static analysis tool.

Fixes: a7e79840991e ("Hexagon: Add page table header files & etc.")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested only for hexagon (kernel/fork.o, clang 14 with the
  minimum-version check bypassed); not run on hardware.
- checkpatch.pl --strict: no errors or warnings.
---
 arch/hexagon/include/asm/pgalloc.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/hexagon/include/asm/pgalloc.h b/arch/hexagon/include/asm/pgalloc.h
index 937a11ef4c33..20f639f214c7 100644
--- a/arch/hexagon/include/asm/pgalloc.h
+++ b/arch/hexagon/include/asm/pgalloc.h
@@ -23,6 +23,8 @@ static inline pgd_t *pgd_alloc(struct mm_struct *mm)
 	pgd_t *pgd;
 
 	pgd = __pgd_alloc(mm, 0);
+	if (!pgd)
+		return NULL;
 
 	/*
 	 * There may be better ways to do this, but to ensure

---
base-commit: 7e1392a42ea288d70a266f6553fe06f57f8647ea
change-id: 20261216-kbug-l2992-052f22a0ef99

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


