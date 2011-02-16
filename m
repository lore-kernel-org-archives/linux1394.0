Date: Wed, 16 Feb 2011 10:41:12 +0100
From: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Subject: Re: [PATCH] firewire: ohci: prevent iso completion callbacks after
	context stop
Message-ID: <20110216094112.GC15327@ltw.loris.tv>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<4D5928AA.4060609@ladisch.de> <20110214224106.GQ17349@redhat.com>
	<4D5A3819.2030105@ladisch.de> <20110215093627.701129ce@stein>
	<4D5B999B.6050007@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4D5B999B.6050007@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wed, Feb 16, 2011 at 10:32:11AM +0100, Clemens Ladisch wrote:

> To prevent the iso packet callback from being called after
> fw_iso_context_stop() has returned, make sure that the
> context's tasklet has finished executing before that.

I wonder if this could help with FFADO's termination bug.

(not tested yet)

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver



