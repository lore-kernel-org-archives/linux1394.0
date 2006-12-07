Message-ID: <4577B338.6060004@s5r6.in-berlin.de>
Date: Thu, 07 Dec 2006 07:22:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iSight audio driver + csr1212.c patch
References: <mailman.0.1165452724.10472.linux1394-devel@lists.sourceforge.net>
	<8C871747-EAF5-4619-99C5-DFCD5C84257B@dyne.org>
In-Reply-To: <8C871747-EAF5-4619-99C5-DFCD5C84257B@dyne.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: xant <xant@dyne.org>
Cc: linux1394-devel@lists.sourceforge.net

xant wrote:
> to make it works properly, I had to apply a little patch to csr1212.c
> (in the linux ieee1394 subtree). The actual implementation of the
> "csr1212_key_id_type_map" table doesn't support some node types ...
> and iSight uses some of them for the audio unit. This

If in any way possible, please post the patch in the canonical patch
format (with short description and a Signed-off-by line with real name,
see linux/Documentation/SubmittingPatches). Also post the patch as
inline text, or if your mailer mangles whitespace, as text/plain or
text/x-patch attachment in 7bit encoding.

I haven't looked into the spec and the affected driver code yet, but
have a suggestion: It might be better to replace the two affected /*
Reserved */ comments by something like /* Reserved, used by Apple iSight */.
-- 
Stefan Richter
-=====-=-==- ==-- --===
http://arcgraph.de/sr/



