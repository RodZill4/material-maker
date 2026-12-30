Colorize node
~~~~~~~~~~~~~

The **Colorize** node applies a user-defined gradient to a 3D texture: black pixels
will be colored with the leftmost color of the gradient and white pixels will take
the rightmost color.

.. image:: images/node_3d_texture_colorize.png
	:align: center

Inputs
......

The **Colorize** node inputs a 3D texture and implicitely converts it to grayscale.

Outputs
.......

The **Colorize** node provides a single color 3D texture.

Parameters
..........

The **Colorize** node accepts the following parameters:

* **Clamp** which restricts the result to the [0, 1] range

* The **Gradient** to be applied to the input texture

Example images
..............

.. image:: images/node_3d_texture_colorize_sample.png
	:align: center
