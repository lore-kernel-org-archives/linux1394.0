Subject: Re: Problems with new rawISO - API.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de>
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de>
Message-Id: <1038319870.19638.267.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 06:21:02 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Carsten =?ISO-8859-1?Q?K=FCbler?= <kuebler@ira.uka.de>
Cc: "Linux1394-Devel@Lists.   Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-26 at 02:37, Carsten Kübler wrote:
> Hello,
> 
> I tried to use the new raw1394 iso API. I use the attached two programs from
> this mailinglist.

Your problem is the use of start_on_cycle, second parameter to
raw1394_iso_xmit_start() in ISOPutter.c. Change it from 50 to -1, and it
iterates.





