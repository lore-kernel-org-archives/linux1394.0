Message-ID: <425D975A.8050503@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] firmware version
References: <20050405173848.GU1111@conscoop.ottawa.on.ca> <4252FB57.90909@joow.be> <20050413201704.GC1111@conscoop.ottawa.on.ca>
In-Reply-To: <20050413201704.GC1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 13 15:06:15 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Pieter Palmers <pieterp@joow.be>, freebob-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Jody McIntyre wrote:
> allocation fix.  Multichannel ISO receive still sucks; it should be possible
> to use both legacy and non-legacy modes at the same time, but with this

The point of deprecation is to eliminate worries such as this. The 
legacy raw1394 iso API has been marked deprecated for the past two 
libraw1394 releases.



