Subject: Re: small patch to libraw1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <23563.1092061515@www6.gmx.net>
References: <23563.1092061515@www6.gmx.net>
Message-Id: <1101408127.20915.28.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 25 10:49:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: t-stop@gmx.de
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Your patch is applied - will be in release 1.1.0. Thanks.

On Mon, 2004-08-09 at 16:25 +0200, t-stop@gmx.de wrote:
> Hello,
> 
> today we realized a unitilized variable in libraw1394 that may cause
> errors. The second patch is a deleteion of a string to string copy operation
> where the source and the destination are the same pointer.
> Could somebody apply this Patch to the CVS? I don't think it can harm
> anything. Do you have any doubts?
no





