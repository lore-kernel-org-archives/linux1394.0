Message-ID: <4CC92B0A.1070109@s5r6.in-berlin.de>
Date: Thu, 28 Oct 2010 09:49:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 4/4] Process multiple inotify events
References: <1288186188-3192-1-git-send-email-phurley@charter.net>
	<4CC92620.3070802@s5r6.in-berlin.de>
In-Reply-To: <4CC92620.3070802@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Looks good overall.

Patch 4/4, that is.  Haven't looked at 1/4 and 3/4 in detail yet.

> Could be something for the imminent 2.0.6 release.

Or maybe not, since there are more issues connected with file removals/
additions, and changing the behaviour of libraw1394 before some of those other
issues are addressed might not be a good idea if we want to avoid regressions.
-- 
Stefan Richter
-=====-==-=- =-=- ===--
http://arcgraph.de/sr/



