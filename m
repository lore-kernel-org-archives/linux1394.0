Subject: Re: libraw1394 raw1394_errcode_to_errno() crash
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050226065524.GE90380@surrealistic.net>
References: <20050226065524.GE90380@surrealistic.net>
Message-Id: <1112811659.7324.9.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 11:22:39 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Westfall <jwestfall@surrealistic.net>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2005-02-25 at 22:55 -0800, Jim Westfall wrote:
> I am getting a reproduceable crash in raw1394_errcode_to_errno().  I am 
> running 2.6.10 on a ppc, with current svn of libraw1394.
[...]
> pretty straight forward crash, the value returned by 
> raw1394_get_ack(errcode) is greater then the size of the ack2errno array.

Applied to svn. Thanks, Jim.





