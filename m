Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <3DBDAF87.6090606@keyww.com>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <3DBDAF87.6090606@keyww.com>
Message-ID: <m3adky8b24.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 14:17:09 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net

Travis Griggs <tgriggs@keyww.com> writes:

[...]

> 3) This is a very naive question. And it may just invalidate the only
> dumb question is the unasked one... but i gotta know. These cards I'm
> using have three physical connectors. From an API point of view, do
> these map to ports? Are the port numbers dynamic or hard coded to
> their position? Just trying to figure out how to associate the API
> with what the actual interface the card presents is.

The name 'port' is rather misleading, no wonder it causes some
confusion.  What it refers to, is which of your host controllers (if
you have more than one in your pc) you want to access through the
raw1394 handle.

Kristian




