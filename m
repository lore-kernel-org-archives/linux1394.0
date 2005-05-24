Subject: Re: plug operations
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42933CC0.8080705@joow.be>
References: <42933CC0.8080705@joow.be>
Message-Id: <1116947575.30318.88.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 24 08:22:36 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

On Tue, 2005-05-24 at 16:40 +0200, Pieter Palmers wrote:
> Dan,
> 
> I can't find how to use local plugs with libiec61883. There are 
> functions to init and create them, but how do we know when another node 
> manipulates them?

libraw1394 provides a callback, which is what libiec61883 uses to
provide responses to transactions on the configured plugs.

> I could iterate() on the handle the plugs are created on, but how do I 
> access the plug contents?

Using the normal plug access functions in libiec61883, which are
currently private because I did not yet figure out a nice, endian-safe
way to expose them.

We need to do more design in the plug hosting area. Necessity is the
mother of invention. One thought has been that we need a defacto plug
(and csr unit directory) daemon to properly support multiple
applications.





