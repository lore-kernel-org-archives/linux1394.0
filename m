Subject: Re: [PATCH] fix max_partial_datagrams check
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050111185449.GE17120@conscoop.ottawa.on.ca>
References: <20050111185449.GE17120@conscoop.ottawa.on.ca>
Message-Id: <1105679502.7830.96.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 13 21:14:17 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <linux1394@modernduck.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2005-01-11 at 13:54 -0500, Jody McIntyre wrote:
> Fixed removal of old partial datagrams.  Since max_partial_datagrams can
> be changed at runtime, there may be _more_ than max_partial_datagrams
> in the list.  Also removed obsolote comment.

committed





