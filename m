From: Ben Collins <bcollins@debian.org>
Subject: Re: [2.5 patch] convert pcilynx.c to C99 initializers
Message-ID: <20030103061529.GL10180@hopper.phunnypharm.org>
References: <20030103061052.GY6114@fs.tum.de>
Mime-Version: 1.0
In-Reply-To: <20030103061052.GY6114@fs.tum.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  2 22:23:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@fs.tum.de>
Cc: andreas.bombe@munich.netsurf.de, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Fri, Jan 03, 2003 at 07:10:52AM +0100, Adrian Bunk wrote:
> Hi Andreas,
> 
> in 2.5.54 struct i2c_adapter changed resulting in a compile error in
> pcilynx.c. The patch below that converts pcilynx.c to C99 initializers 
> fixes it.

Applied to the SVN repo. Linus should get this over the weekend when I
sync with him.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



