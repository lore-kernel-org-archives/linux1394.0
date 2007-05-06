Message-ID: <463E3E2D.8080109@s5r6.in-berlin.de>
Date: Sun, 06 May 2007 22:44:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libiec61883 fixes
References: <463E39C4.4080307@users.sourceforge.net>
In-Reply-To: <463E39C4.4080307@users.sourceforge.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <mweihs@users.sourceforge.net>
Cc: krh@redhat.com, Linux1394 devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>

Manfred Weihs wrote:
> 2) I fixed the buffer variable in the fill_packet function to unsigned
> char. The problem with (signed) char was that the compiler treats values
> greater than 127 as negative and when it implicitly converts them to
> (long) integers for the bit shifting operations, it sets all the more
> significant bits

BTW, char should generally not be used for 8bit integers (only for
actual characters).  Such integers should always be explicitly declared
as signed char or unsigned char.  The reason is that compilers are free
to implement char as either signed char or unsigned char.  In that
regard, char is different from the default signedness of int and long int.
-- 
Stefan Richter
-=====-=-=== -=-= --==-
http://arcgraph.de/sr/



