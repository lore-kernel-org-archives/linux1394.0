Subject: Re: Dynamic ConfigROM Support
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1054242693.19130.117.camel@stevek>
References: <1054242693.19130.117.camel@stevek>
Message-Id: <1054326020.2085.170.camel@ha008>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 30 13:32:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-05-29 at 17:11, Steve Kinneberg wrote:
> What I'd like to know is does anybody have any problems with porting the
> librom1394 code to kernel space or would the generic IEEE 1212 support
> that Kristian started be the preferred route for kernel side dynamic
> ConfigROM support.

I am not very happy with the rom manipulation code I have written. It is
very inflexible but is easy just to set a simple, single unit directory
entry (mainly for AV/C target, then eth1394). Much of the difficulty of
the code and its lack of flexibility is due to the way it manages the
rom image "in place." I think a design that has an abstract tree-like
structure and generates a new image from it would be better.





