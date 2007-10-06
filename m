Message-ID: <47081856.3000307@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 01:20:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/7] firewire: in-code doc updates.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202331.29219.30250.stgit@gandelf.nowhere.earth>
	<47080FF4.5010901@s5r6.in-berlin.de>
	<20071006230249.GU26436@nan92-1-81-57-214-146.fbx.proxad.net>
In-Reply-To: <20071006230249.GU26436@nan92-1-81-57-214-146.fbx.proxad.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> On Sun, Oct 07, 2007 at 12:45:08AM +0200, Stefan Richter wrote:
>> it doesn't make anything clearer (to me at least).
...
> This comment was as attempt to say that no dereferencements of this
> pointer occur in that case.
> 
> I can try to reformulate the comment.  Would the following be more
> useful ?
> 
>  When the stack is empty, this yields an invalid value, but that
>  pointer will never be dereferenced.

Yes, that's more to the point.
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/

