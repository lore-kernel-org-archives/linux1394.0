Subject: Re: cycle master
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <001e01c284f0$b8dc2d90$4b481280@ai.sri.com>
References: <001e01c284f0$b8dc2d90$4b481280@ai.sri.com>
Message-Id: <1036639121.3238.12.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 19:26:04 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-05 at 12:28, Kurt Konolige wrote:
> Ben, are you going to put in the cycle master patch?  It was tested and
> found to work.
> 
While I pointed out that there is actually a side-effect for pcilynx as
a result of the patch, I suggest we go ahead and commit and kindly
request a pcilynx developer (Manfred?) make the small fix to fix it. In
fact, in the meantime, Ben, it should not be hard just to make pcilynx
properly handle short vs. long and just ignore the root options until
someone can implement and test the root holdoff option.






